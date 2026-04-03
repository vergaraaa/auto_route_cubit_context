import 'package:auto_route_cubit_context/core/repositories/repositories.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_state.dart';
part 'login_cubit.freezed.dart';

class LoginCubit extends Cubit<LoginState> {
  final AuthenticationRepository _authenticationRepository;

  LoginCubit({required AuthenticationRepository authenticationRepository})
    : _authenticationRepository = authenticationRepository,
      super(const LoginState());

  Future<void> login(String mobile, String password) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      await _authenticationRepository.login(mobile: mobile, password: password);
      emit(state.copyWith(isLoading: false));
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          error: 'Login failed. Please try again.',
        ),
      );
    }
  }
}
