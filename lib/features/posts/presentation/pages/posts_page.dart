import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../di/app_binding.dart';
import '../bloc/post_bloc.dart';
import '../bloc/post_event.dart';
import '../bloc/post_state.dart';

class PostsPage extends StatelessWidget {
  const PostsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<PostBloc>()..add(LoadPostsEvent()),
      child: Scaffold(
        appBar: AppBar(title: const Text("Posts CRUD")),
        floatingActionButton: FloatingActionButton(
          onPressed: () => context.push('/add-post'), // GoRouter navigation
          child: const Icon(Icons.add),
        ),
        body: BlocConsumer<PostBloc, PostState>(
          listener: (context, state) {
            if (state is PostError) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
            } else if (state is PostOperationSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          builder: (context, state) {
            if (state is PostLoading) {
              return const LoadingWidget();
            } else if (state is PostLoaded) {
              return ListView.builder(
                itemCount: state.posts.length,
                itemBuilder: (context, index) {
                  final post = state.posts[index];
                  return Dismissible(
                    key: Key(post.id.toString()),
                    background: Container(color: Colors.red, alignment: Alignment.centerRight, padding: const EdgeInsets.only(right: 20), child: const Icon(Icons.delete, color: Colors.white)),
                    onDismissed: (direction) {
                      context.read<PostBloc>().add(DeletePostEvent(post.id!));
                    },
                    child: ListTile(
                      title: Text(post.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                      subtitle: Text(post.body, maxLines: 2, overflow: TextOverflow.ellipsis),
                      trailing: IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () {
                          // Pass the post object via extra
                          context.push('/edit-post', extra: post);
                        },
                      ),
                    ),
                  );
                },
              );
            }
            return const Center(child: Text("No posts found"));
          },
        ),
      ),
    );
  }
}