import 'package:auto_route/auto_route.dart';
import 'package:auto_route_cubit_context/features/coupons/state/state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class CouponsWrapperPage extends StatelessWidget {
  const CouponsWrapperPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CouponsCubit()..loadCoupons(),
      child: const AutoRouter(),
    );
  }
}
