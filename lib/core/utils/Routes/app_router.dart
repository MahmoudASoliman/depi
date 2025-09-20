import 'package:depi/Fetures/auth/presentation/views/login_view.dart';
import 'package:depi/Fetures/auth/presentation/views/register_view.dart';
import 'package:depi/Fetures/comments/presentation/views/comments_view.dart';

import 'package:depi/Fetures/posts/presentation/views/posts_view.dart';
import 'package:depi/core/utils/Routes/router_names.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static final router = GoRouter(
    routes: [
      GoRoute(
        path: RoutesNames.registerView,
        name: RoutesNames.registerView,
        builder: (context, state) => const RegisterView(),
      ),
      GoRoute(
        path: RoutesNames.loginView,
        name: RoutesNames.loginView,
        builder: (context, state) => const LoginView(),
      ),
      GoRoute(
        path: RoutesNames.commentsView,
        name: RoutesNames.commentsView,
        builder: (context, state) => const CommentsScreen(),
      ),
      GoRoute(
        path: RoutesNames.postsView,
        name: RoutesNames.postsView,
        builder: (context, state) => const PostsView(),
      ),
    ],
  );
}
