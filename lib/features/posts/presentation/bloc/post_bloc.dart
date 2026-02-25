import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/post_repository.dart';
import 'post_event.dart';
import 'post_state.dart';

class PostBloc extends Bloc<PostEvent, PostState> {
  final PostRepository repository;

  PostBloc(this.repository) : super(PostInitial()) {
    on<LoadPostsEvent>(_onLoadPosts);
    on<CreatePostEvent>(_onCreatePost);
    on<UpdatePostEvent>(_onUpdatePost);
    on<DeletePostEvent>(_onDeletePost);
  }

  Future<void> _onLoadPosts(LoadPostsEvent event, Emitter<PostState> emit) async {
    emit(PostLoading());
    final result = await repository.getPosts();
    result.fold(
      (failure) => emit(PostError(failure.message)),
      (posts) => emit(PostLoaded(posts)),
    );
  }

  Future<void> _onCreatePost(CreatePostEvent event, Emitter<PostState> emit) async {
    emit(PostLoading());
    final result = await repository.createPost(event.post);
    result.fold(
      (failure) => emit(PostError(failure.message)),
      (success) {
        emit(const PostOperationSuccess("Post Created Successfully"));
        add(LoadPostsEvent()); // Reload list
      },
    );
  }

  Future<void> _onUpdatePost(UpdatePostEvent event, Emitter<PostState> emit) async {
    emit(PostLoading());
    final result = await repository.updatePost(event.post);
    result.fold(
      (failure) => emit(PostError(failure.message)),
      (success) {
        emit(const PostOperationSuccess("Post Updated Successfully"));
        add(LoadPostsEvent()); // Reload list
      },
    );
  }

  Future<void> _onDeletePost(DeletePostEvent event, Emitter<PostState> emit) async {
    // Note: We don't emit Loading here to avoid full screen loader, 
    // but for simplicity in this example, we will.
    emit(PostLoading());
    final result = await repository.deletePost(event.id);
    result.fold(
      (failure) => emit(PostError(failure.message)),
      (success) {
        emit(const PostOperationSuccess("Post Deleted Successfully"));
        add(LoadPostsEvent());
      },
    );
  }
}