import 'package:auto_route_cubit_context/core/repositories/repositories.dart';
import 'package:auto_route_cubit_context/core/router/router.dart';
import 'package:auto_route_cubit_context/core/state/state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthenticationCubit(
        authenticationRepository: context.read<AuthenticationRepository>(),
        userRepository: context.read<UserRepository>(),
      ),
      child: BlocListener<AuthenticationCubit, AuthenticationState>(
        listener: (context, state) {
          if (state is Authenticated) {
            _appRouter.replaceAll([const DashboardWrapperRoute()]);
          } else if (state is Unauthenticated) {
            _appRouter.replaceAll([const LoginRoute()]);
          }
        },
        child: MaterialApp.router(
          routerConfig: _appRouter.config(),
          title: 'My App',
        ),
      ),
    );
  }
}
