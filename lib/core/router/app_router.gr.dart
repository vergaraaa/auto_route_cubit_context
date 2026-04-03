// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i8;
import 'package:auto_route_cubit_context/features/auth/pages/login_page.dart'
    as _i6;
import 'package:auto_route_cubit_context/features/coupons/pages/coupon_detail_page.dart'
    as _i1;
import 'package:auto_route_cubit_context/features/coupons/pages/coupons_page.dart'
    as _i2;
import 'package:auto_route_cubit_context/features/coupons/pages/coupons_wrapper_page.dart'
    as _i3;
import 'package:auto_route_cubit_context/features/dashboard/pages/dashboard_page.dart'
    as _i4;
import 'package:auto_route_cubit_context/features/dashboard/pages/dashboard_wrapper_page.dart'
    as _i5;
import 'package:auto_route_cubit_context/features/splash/pages/splash_page.dart'
    as _i7;
import 'package:flutter/material.dart' as _i9;

/// generated route for
/// [_i1.CouponDetailPage]
class CouponDetailRoute extends _i8.PageRouteInfo<CouponDetailRouteArgs> {
  CouponDetailRoute({
    _i9.Key? key,
    required String id,
    List<_i8.PageRouteInfo>? children,
  }) : super(
         CouponDetailRoute.name,
         args: CouponDetailRouteArgs(key: key, id: id),
         rawPathParams: {'id': id},
         initialChildren: children,
       );

  static const String name = 'CouponDetailRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<CouponDetailRouteArgs>(
        orElse: () => CouponDetailRouteArgs(id: pathParams.getString('id')),
      );
      return _i1.CouponDetailPage(key: args.key, id: args.id);
    },
  );
}

class CouponDetailRouteArgs {
  const CouponDetailRouteArgs({this.key, required this.id});

  final _i9.Key? key;

  final String id;

  @override
  String toString() {
    return 'CouponDetailRouteArgs{key: $key, id: $id}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CouponDetailRouteArgs) return false;
    return key == other.key && id == other.id;
  }

  @override
  int get hashCode => key.hashCode ^ id.hashCode;
}

/// generated route for
/// [_i2.CouponsPage]
class CouponsRoute extends _i8.PageRouteInfo<void> {
  const CouponsRoute({List<_i8.PageRouteInfo>? children})
    : super(CouponsRoute.name, initialChildren: children);

  static const String name = 'CouponsRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i2.CouponsPage();
    },
  );
}

/// generated route for
/// [_i3.CouponsWrapperPage]
class CouponsWrapperRoute extends _i8.PageRouteInfo<void> {
  const CouponsWrapperRoute({List<_i8.PageRouteInfo>? children})
    : super(CouponsWrapperRoute.name, initialChildren: children);

  static const String name = 'CouponsWrapperRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i3.CouponsWrapperPage();
    },
  );
}

/// generated route for
/// [_i4.CreatePostTabPage]
class CreatePostTabRoute extends _i8.PageRouteInfo<void> {
  const CreatePostTabRoute({List<_i8.PageRouteInfo>? children})
    : super(CreatePostTabRoute.name, initialChildren: children);

  static const String name = 'CreatePostTabRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i4.CreatePostTabPage();
    },
  );
}

/// generated route for
/// [_i4.DashboardPage]
class DashboardRoute extends _i8.PageRouteInfo<void> {
  const DashboardRoute({List<_i8.PageRouteInfo>? children})
    : super(DashboardRoute.name, initialChildren: children);

  static const String name = 'DashboardRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i4.DashboardPage();
    },
  );
}

/// generated route for
/// [_i5.DashboardWrapperPage]
class DashboardWrapperRoute extends _i8.PageRouteInfo<void> {
  const DashboardWrapperRoute({List<_i8.PageRouteInfo>? children})
    : super(DashboardWrapperRoute.name, initialChildren: children);

  static const String name = 'DashboardWrapperRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i5.DashboardWrapperPage();
    },
  );
}

/// generated route for
/// [_i4.HomeTabPage]
class HomeTabRoute extends _i8.PageRouteInfo<void> {
  const HomeTabRoute({List<_i8.PageRouteInfo>? children})
    : super(HomeTabRoute.name, initialChildren: children);

  static const String name = 'HomeTabRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i4.HomeTabPage();
    },
  );
}

/// generated route for
/// [_i6.LoginPage]
class LoginRoute extends _i8.PageRouteInfo<void> {
  const LoginRoute({List<_i8.PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return _i8.WrappedRoute(child: const _i6.LoginPage());
    },
  );
}

/// generated route for
/// [_i4.NotificationsTabPage]
class NotificationsTabRoute extends _i8.PageRouteInfo<void> {
  const NotificationsTabRoute({List<_i8.PageRouteInfo>? children})
    : super(NotificationsTabRoute.name, initialChildren: children);

  static const String name = 'NotificationsTabRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i4.NotificationsTabPage();
    },
  );
}

/// generated route for
/// [_i4.ProfileTabPage]
class ProfileTabRoute extends _i8.PageRouteInfo<void> {
  const ProfileTabRoute({List<_i8.PageRouteInfo>? children})
    : super(ProfileTabRoute.name, initialChildren: children);

  static const String name = 'ProfileTabRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i4.ProfileTabPage();
    },
  );
}

/// generated route for
/// [_i4.SearchTabPage]
class SearchTabRoute extends _i8.PageRouteInfo<void> {
  const SearchTabRoute({List<_i8.PageRouteInfo>? children})
    : super(SearchTabRoute.name, initialChildren: children);

  static const String name = 'SearchTabRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i4.SearchTabPage();
    },
  );
}

/// generated route for
/// [_i7.SplashPage]
class SplashRoute extends _i8.PageRouteInfo<void> {
  const SplashRoute({List<_i8.PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i7.SplashPage();
    },
  );
}
