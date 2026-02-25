import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../di/app_binding.dart';
import '../../domain/entities/post_entity.dart';
import '../bloc/post_bloc.dart';
import '../bloc/post_event.dart';
import '../bloc/post_state.dart';

class PostAddEditPage extends StatefulWidget {
  final PostEntity? post; // If null, we are adding. If not null, we are editing.

  const PostAddEditPage({super.key, this.post});

  @override
  State<PostAddEditPage> createState() => _PostAddEditPageState();
}

class _PostAddEditPageState extends State<PostAddEditPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _bodyController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.post?.title ?? '');
    _bodyController = TextEditingController(text: widget.post?.body ?? '');
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.post != null;

    return BlocProvider(
      create: (context) => sl<PostBloc>(),
      child: BlocListener<PostBloc, PostState>(
        listener: (context, state) {
          if (state is PostOperationSuccess) {
            context.pop(); // Go back to list on success
          } else if (state is PostError) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        child: Scaffold(
          appBar: AppBar(title: Text(isEditing ? "Edit Post" : "Add Post")),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _titleController,
                    decoration: const InputDecoration(labelText: "Title"),
                    validator: (value) => value!.isEmpty ? "Title cannot be empty" : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _bodyController,
                    decoration: const InputDecoration(labelText: "Body"),
                    maxLines: 5,
                    validator: (value) => value!.isEmpty ? "Body cannot be empty" : null,
                  ),
                  const SizedBox(height: 24),
                  Builder(
                    builder: (context) {
                      return ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            final post = PostEntity(
                              id: widget.post?.id, // Keep ID if editing
                              title: _titleController.text,
                              body: _bodyController.text,
                            );
                            
                            if (isEditing) {
                              context.read<PostBloc>().add(UpdatePostEvent(post));
                            } else {
                              context.read<PostBloc>().add(CreatePostEvent(post));
                            }
                          }
                        },
                        child: Text(isEditing ? "Update" : "Create"),
                      );
                    }
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}