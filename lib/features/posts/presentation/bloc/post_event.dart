import 'package:equatable/equatable.dart';
import '../../domain/entities/post_entity.dart';

abstract class PostEvent extends Equatable {
  const PostEvent();
  @override
  List<Object> get props => [];
}

class LoadPostsEvent extends PostEvent {}

class CreatePostEvent extends PostEvent {
  final PostEntity post;
  const CreatePostEvent(this.post);
}

class UpdatePostEvent extends PostEvent {
  final PostEntity post;
  const UpdatePostEvent(this.post);
}

class DeletePostEvent extends PostEvent {
  final int id;
  const DeletePostEvent(this.id);
}