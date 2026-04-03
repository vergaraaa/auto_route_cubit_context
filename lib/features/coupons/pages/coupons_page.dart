import 'package:auto_route/auto_route.dart';
import 'package:auto_route_cubit_context/core/router/app_router.gr.dart';
import 'package:auto_route_cubit_context/features/coupons/state/state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class CouponsPage extends StatelessWidget {
  const CouponsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Coupons'),
        leading: const AutoLeadingButton(),
      ),
      body: BlocBuilder<CouponsCubit, CouponsState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return ListView.builder(
            itemCount: state.coupons.length,
            itemBuilder: (context, index) {
              final coupon = state.coupons[index];
              return ListTile(
                title: Text(coupon.title),
                subtitle: Text('${coupon.discountPercentage}% off'),
                onTap: () {
                  context.router.push(CouponDetailRoute(id: coupon.id));
                },
              );
            },
          );
        },
      ),
    );
  }
}
