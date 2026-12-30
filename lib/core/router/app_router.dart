import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:seriously/features/home/home_screen.dart';
import 'package:seriously/features/poc/app_picker_screen.dart';
import 'package:seriously/features/poc/permissions_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
      GoRoute(
        path: '/permissions',
        builder: (context, state) => const PermissionsScreen(),
      ),
      GoRoute(
        path: '/apps',
        builder: (context, state) => const AppPickerScreen(),
      ),
    ],
  );
});
