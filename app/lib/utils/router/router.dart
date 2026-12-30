import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:shop/ui/home/home_screen.dart';

class AppRouter {
  AppRouter._();
  static final GoRouter router = GoRouter(
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        builder: (BuildContext context, GoRouterState state) {
          return const HomeScreen();
        },
        routes: <RouteBase>[
          // GoRoute(
          //   path: 'details',
          //   builder: (BuildContext context, GoRouterState state) {
          //     return const DetailsScreen();
          //   },
          // ),
        ],
      ),
    ],
  );
}
