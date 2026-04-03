import 'dart:async';

import 'package:auto_route_cubit_context/core/models/models.dart';
import 'package:auto_route_cubit_context/core/repositories/repositories.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'authentication_cubit.freezed.dart';
part 'authentication_state.dart';

class AuthenticationCubit extends Cubit<AuthenticationState> {
  AuthenticationCubit({
    required AuthenticationRepository authenticationRepository,
    required UserRepository userRepository,
  }) : _authenticationRepository = authenticationRepository,
       _userRepository = userRepository,
       super(const AuthenticationState.unknown()) {
    _subscribeToAuthenticationStatus();
  }

  final AuthenticationRepository _authenticationRepository;
  final UserRepository _userRepository;
  StreamSubscription<AuthenticationStatus>? _authStatusSubscription;

  void _subscribeToAuthenticationStatus() {
    _authStatusSubscription = _authenticationRepository.status.listen((
      AuthenticationStatus status,
    ) async {
      switch (status) {
        case AuthenticationStatus.unknown:
          emit(const AuthenticationState.unknown());
          break;
        case AuthenticationStatus.authenticated:
          try {
            final user = await _userRepository.getUser();
            emit(AuthenticationState.authenticated(user));
          } catch (_) {
            emit(const AuthenticationState.unauthenticated());
          }
          break;
        case AuthenticationStatus.unauthenticated:
          emit(const AuthenticationState.unauthenticated());
          break;
      }
    }, onError: addError);
  }

  Future<void> login(String mobile, String password) async {
    await _authenticationRepository.login(mobile: mobile, password: password);
  }

  void logout() {
    _authenticationRepository.logout();
  }

  @override
  Future<void> close() {
    _authStatusSubscription?.cancel();
    return super.close();
  }
}
