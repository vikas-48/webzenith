import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:webzenith_social/features/auth/ui/signup_page.dart';
import 'package:webzenith_social/features/feed/ui/create_post_page.dart';
import '../features/auth/ui/login_page.dart';
import '../features/feed/ui/feed_page.dart';
import '../features/profile/ui/profile_page.dart';
import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart';

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.listen((_) {
      notifyListeners();
    });
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  Future<void> dispose() async {
    _subscription.cancel();
    super.dispose();
  }
}

class AppRouter {
  static final _authRefresh = GoRouterRefreshStream(
    Supabase.instance.client.auth.onAuthStateChange,
  );

  static final router = GoRouter(
    // ✅ Start at root (NOT /login)
    initialLocation: '/',

    refreshListenable: _authRefresh,

    redirect: (context, state) {
      final user = Supabase.instance.client.auth.currentUser;
      final location = state.matchedLocation;

      final isLoggingIn = location == '/login' || location == '/signup';

      // 🔒 Not logged in → login
      if (user == null && !isLoggingIn) {
        return '/login';
      }

      // ✅ Logged in → feed
      if (user != null && isLoggingIn) {
        return '/feed';
      }

      return null;
    },

    routes: [
      GoRoute(
        path: '/',
        redirect: (_, __) => '/feed',
      ),
      GoRoute(
        path: '/login',
        builder: (_, __) => const LoginPage(),
      ),
      GoRoute(
        path: '/signup',
        builder: (_, __) => const SignupPage(),
      ),
      GoRoute(
        path: '/feed',
        builder: (_, __) => const FeedPage(),
      ),
      GoRoute(
        path: '/create-post',
        builder: (_, __) => const CreatePostPage(),
      ),
      GoRoute(
        path: '/profile/:id',
        builder: (context, state) {
          final userId = state.pathParameters['id']!;
          return ProfilePage(userId: userId);
        },
      ),
    ],
  );
}
