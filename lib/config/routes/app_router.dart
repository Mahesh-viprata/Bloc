import 'package:go_router/go_router.dart';
import '../../features/posts/domain/entities/post_entity.dart';
import '../../features/posts/presentation/pages/post_add_edit_page.dart';
import '../../features/posts/presentation/pages/posts_page.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const PostsPage(),
      ),
      GoRoute(
        path: '/add-post',
        builder: (context, state) => const PostAddEditPage(),
      ),
      GoRoute(
        path: '/edit-post',
        builder: (context, state) {
          // Retrieve the post object passed from the list
          final post = state.extra as PostEntity; 
          return PostAddEditPage(post: post);
        },
      ),
    ],
  );
}