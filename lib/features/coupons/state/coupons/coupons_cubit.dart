import 'package:auto_route_cubit_context/core/models/models.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'coupons_state.dart';
part 'coupons_cubit.freezed.dart';

class CouponsCubit extends Cubit<CouponsState> {
  CouponsCubit() : super(const CouponsState());

  void loadCoupons() async {
    emit(state.copyWith(isLoading: true, error: null));
    await Future.delayed(const Duration(seconds: 1));

    final mockCoupons = [
      const Coupon(id: '1', title: 'Welcome Discount', discountPercentage: 10),
      const Coupon(id: '2', title: 'Summer Sale', discountPercentage: 20),
      const Coupon(id: '3', title: 'VIP Exclusive', discountPercentage: 50),
    ];

    emit(state.copyWith(isLoading: false, coupons: mockCoupons));
  }
}
