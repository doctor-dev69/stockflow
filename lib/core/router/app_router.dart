import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:stock_flow/features/authentication/presentation/screens/reset_password_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'dart:async';

import 'package:stock_flow/features/dashboard/presentation/screens/main_screen.dart';
import 'package:stock_flow/features/products/presentation/screens/add_product_screen.dart';
import 'package:stock_flow/features/authentication/presentation/screens/login_screen.dart';
import 'package:stock_flow/features/authentication/presentation/screens/signup_screen.dart';
import 'package:stock_flow/features/authentication/presentation/screens/forgot_password_screen.dart';
import 'package:stock_flow/features/sales/presentation/screens/add_sale_screen.dart';

class AuthRefreshNotifier extends ChangeNotifier {
  AuthRefreshNotifier() {
    _subscription = Supabase.instance.client.auth.onAuthStateChange.listen(
      (data) {
        if (data.event == AuthChangeEvent.passwordRecovery) {
          isPasswordRecovery = true;
        }

        if (data.event == AuthChangeEvent.signedOut) {
          isPasswordRecovery = false;
        }

        notifyListeners();
      },
      onError: (error, stackTrace) {
        debugPrint('Auth state error: $error');
      },
    );
  }

  bool isPasswordRecovery = false;

  late final StreamSubscription<AuthState> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

class AppRouter {
  static final _authRefresh = AuthRefreshNotifier();

  static final GoRouter router = GoRouter(
    initialLocation: '/',
    refreshListenable: _authRefresh,

    redirect: (context, state) {
      final isLoggedIn = Supabase.instance.client.auth.currentSession != null;

      final isResetPassword = state.matchedLocation == '/reset-password';

      final isGoingToAuth =
          state.matchedLocation == '/login' ||
          state.matchedLocation == '/signup' ||
          state.matchedLocation == '/forgot-password';

      // A recovery event should take the user to the reset screen.
      if (_authRefresh.isPasswordRecovery && !isResetPassword) {
        return '/reset-password';
      }

      // Allow the reset screen to open.
      if (isResetPassword) {
        return null;
      }

      if (!isLoggedIn && !isGoingToAuth) {
        return '/login';
      }

      if (isLoggedIn && isGoingToAuth) {
        return '/';
      }

      return null;
    },

    routes: [
      GoRoute(path: '/', builder: (context, state) => const MainScreen()),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: '/add-product',
        builder: (context, state) => const AddProductScreen(),
      ),
      GoRoute(
        path: '/edit-product',
        builder: (context, state) {
          final product = state.extra as Map<String, dynamic>;

          return AddProductScreen(product: product);
        },
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: '/reset-password',
        builder: (context, state) => const ResetPasswordScreen(),
      ),
      GoRoute(
        path: '/add-sale',
        builder: (context, state) => const AddSaleScreen(),
      ),
    ],
  );
}
