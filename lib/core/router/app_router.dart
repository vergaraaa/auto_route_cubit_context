import 'package:auto_route/auto_route.dart';
import 'package:auto_route_cubit_context/core/router/app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: SplashRoute.page, initial: true, path: '/'),
    AutoRoute(page: LoginRoute.page, path: '/login'),
    AutoRoute(
      page: DashboardWrapperRoute.page,
      path: '/app',
      children: [
        AutoRoute(
          page: DashboardRoute.page,
          path: '',
          initial: true,
          children: [
            AutoRoute(page: HomeTabRoute.page, path: 'home', initial: true),
            AutoRoute(page: SearchTabRoute.page, path: 'search'),
            AutoRoute(page: CreatePostTabRoute.page, path: 'post'),
            AutoRoute(page: NotificationsTabRoute.page, path: 'notifications'),
            AutoRoute(page: ProfileTabRoute.page, path: 'profile'),
          ],
        ),
        AutoRoute(
          page: CouponsWrapperRoute.page,
          path: 'coupons',
          children: [
            AutoRoute(page: CouponsRoute.page, path: '', initial: true),
            AutoRoute(page: CouponDetailRoute.page, path: ':id'),
          ],
        ),
      ],
    ),
  ];
}
