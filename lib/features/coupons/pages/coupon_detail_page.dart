import 'package:auto_route/auto_route.dart';
import 'package:auto_route_cubit_context/core/models/models.dart';
import 'package:auto_route_cubit_context/features/coupons/state/state.dart';
import 'package:auto_route_cubit_context/features/dashboard/state/state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class CouponDetailPage extends StatelessWidget {
  final String id;

  const CouponDetailPage({super.key, @PathParam('id') required this.id});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CouponsCubit, CouponsState>(
      builder: (context, state) {
        final isDarkMode = context.watch<SettingsCubit>().state.isDarkMode;

        if (state.isLoading) {
          return Scaffold(
            backgroundColor: isDarkMode ? Colors.black : Colors.white,
            appBar: AppBar(
              title: const Text('Loading...'),
              leading: const AutoLeadingButton(),
            ),
            body: const Center(child: CircularProgressIndicator()),
          );
        }

        final matchingCoupons = state.coupons.where((c) => c.id == id);
        final Coupon? myCoupon = matchingCoupons.isNotEmpty
            ? matchingCoupons.first
            : null;

        if (myCoupon == null) {
          return Scaffold(
            backgroundColor: isDarkMode ? Colors.black : Colors.white,
            appBar: AppBar(
              title: const Text('Error'),
              leading: const AutoLeadingButton(),
            ),
            body: const Center(child: Text('Coupon not found!')),
          );
        }

        return Scaffold(
          backgroundColor: isDarkMode ? Colors.black : Colors.white,
          appBar: AppBar(
            title: Text(myCoupon.title),
            leading: const AutoLeadingButton(),
          ),
          body: Center(
            child: Text(
              'Enjoy ${myCoupon.discountPercentage}% off!',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
        );
      },
    );
  }
}
