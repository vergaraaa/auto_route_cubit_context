import 'package:auto_route/auto_route.dart';
import 'package:auto_route_cubit_context/features/dashboard/state/state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class DashboardWrapperPage extends StatelessWidget {
  const DashboardWrapperPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (context) => SettingsCubit())],
      child: const AutoRouter(),
    );
  }
}
