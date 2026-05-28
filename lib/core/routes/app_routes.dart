import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:vault_guard/app.dart';
import 'package:vault_guard/features/dashboard/cubit/valut_cubit/vault_model.dart';
import 'package:vault_guard/features/notification/pages/NotificationsPage.dart';

import '../../features/auth/pages/login_page.dart';
import '../../features/auth/pages/register_page.dart';
import '../../features/dashboard/cubit/valut_cubit/vault_cubit.dart';
import '../../features/dashboard/main_navigation_page.dart';
import '../../features/dashboard/pages/home_page.dart';
import '../../features/dashboard/pages/create_vault_page.dart';
import '../../features/dashboard/pages/vault_detail_page.dart';
import '../../features/dashboard/pages/unlock_vault_page.dart';
import '../../features/profile/pages/edit_profile_page.dart';
import '../../features/profile/pages/profile.dart';
import '../../features/profile/pages/security_page.dart';
import '../../features/vaults/pages/vault_page.dart';
import '../secure_storage.dart/local_storage.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    debugLogDiagnostics: true,
    navigatorKey: navigatorKey,

    initialLocation: '/home',

    redirect: (context, state) async {
      final token = await SecureStorageService.getToken();

      final isLoggedIn = token != null && token.isNotEmpty;

      final isAuthRoute =
          state.matchedLocation == '/login' ||
          state.matchedLocation == '/register';

      if (!isLoggedIn && !isAuthRoute) {
        return '/login';
      }

      if (isLoggedIn && isAuthRoute) {
        return '/home';
      }

      return null;
    },
    observers: [routeObserver],
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainNavigationPage(navigationShell: navigationShell);
        },

        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(path: '/home', builder: (_, __) => const HomePage()),
            ],
          ),

          StatefulShellBranch(
            routes: [
              GoRoute(path: '/vaults', builder: (_, __) => const VaultsPage()),
            ],
          ),

          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/notification',
                builder: (_, __) => const NotificationPage(),
              ),
            ],
          ),

          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (_, __) => const ProfilePage(),
              ),
            ],
          ),
        ],
      ),

      GoRoute(path: '/login', builder: (context, state) => const LoginPage()),

      GoRoute(
        path: '/edit-profile',
        builder: (context, state) {
          final data = state.extra as Map<String, dynamic>;

          return EditProfilePage(
            username: data['username'],
            email: data['email'],
            profileImage: data['profileImage'],
          );
        },
      ),

      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterPage(),
      ),

      // GoRoute(path: '/home', builder: (context, state) => const HomePage()),
      GoRoute(
        path: '/create-vault',
        builder: (context, state) {
          return BlocProvider.value(
            value: context.read<VaultCubit>(),
            child: const CreateVaultPage(),
          );
        },
      ),

      // GoRoute(path: '/vaults', builder: (context, state) => VaultsPage()),

      // GoRoute(
      //   path: '/notification',
      //   builder: (context, state) => NotificationPage(),
      // ),
      // GoRoute(path: '/profile', builder: (context, state) => ProfilePage()),
      GoRoute(
        path: '/security-settings',
        builder: (context, state) {
          return const SecuritySettingsPage();
        },
      ),

      GoRoute(
        path: '/vault-detail/:vaultId',
        builder: (context, state) {
          final vaultId = state.pathParameters['vaultId']!;
          return VaultDetailPage(vaultId: vaultId);
        },
      ),

      GoRoute(
        path: '/unlock-vault/:vaultId',
        builder: (context, state) {
          final vaultId = state.pathParameters['vaultId']!;
          final vault = state.extra as VaultModel;
          return UnlockVaultPage(vaultId: vaultId, vault: vault);
        },
      ),

      GoRoute(
        path: '/edit-vault/:vaultId',
        builder: (context, state) {
          final vaultId = state.pathParameters['vaultId']!;
          return const CreateVaultPage();
        },
      ),
    ],

    errorBuilder: (context, state) {
      return Scaffold(
        body: Center(
          child: Text(
            'Page Not Found\n${state.uri}',
            textAlign: TextAlign.center,
          ),
        ),
      );
    },
  );
}
