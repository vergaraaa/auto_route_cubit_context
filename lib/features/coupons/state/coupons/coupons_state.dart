part of 'coupons_cubit.dart';

@freezed
abstract class CouponsState with _$CouponsState {
  const factory CouponsState({
    @Default(false) bool isLoading,
    @Default([]) List<Coupon> coupons,
    String? error,
  }) = _CouponsState;
}
