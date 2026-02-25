import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/error/exceptions.dart';
import '../models/post_model.dart';

class PostRemoteDataSource {
  final http.Client client;
  final String baseUrl = 'https://jsonplaceholder.typicode.com/posts';

  PostRemoteDataSource(this.client);

  Future<List<PostModel>> fetchPosts() async {
    final response = await client.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => PostModel.fromJson(e)).toList();
    } else {
      throw ServerException('Failed to fetch posts');
    }
  }

  Future<PostModel> addPost(PostModel post) async {
    final response = await client.post(
      Uri.parse(baseUrl),
      body: json.encode(post.toJson()),
      headers: {'Content-type': 'application/json; charset=UTF-8'},
    );
    if (response.statusCode == 201) {
      return PostModel.fromJson(json.decode(response.body));
    } else {
      throw ServerException('Failed to create post');
    }
  }

  Future<PostModel> updatePost(PostModel post) async {
    final response = await client.put(
      Uri.parse('$baseUrl/${post.id}'),
      body: json.encode(post.toJson()),
      headers: {'Content-type': 'application/json; charset=UTF-8'},
    );
    if (response.statusCode == 200) {
      return PostModel.fromJson(json.decode(response.body));
    } else {
      throw ServerException('Failed to update post');
    }
  }

  Future<void> deletePost(int id) async {
    final response = await client.delete(Uri.parse('$baseUrl/$id'));
    if (response.statusCode != 200) {
      throw ServerException('Failed to delete post');
    }
  }
}
