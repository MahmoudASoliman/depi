import 'package:depi/core/api/dio_consumer.dart';

import '../models/post_model.dart';

class PostRepository {
  final DioConsumer api;

  PostRepository({required this.api});

  Future<List<PostModel>> getPosts() async {
    final data = await api.get("posts");
    return (data as List).map((e) => PostModel.fromJson(e)).toList();
  }

  Future<PostModel> createPost(PostModel post) async {
    final data = await api.post("posts", data: post.toJson());
    return PostModel.fromJson(data);
  }

  Future<PostModel> updatePost(PostModel post) async {
    final data = await api.put("posts/${post.id}", data: post.toJson());
    return PostModel.fromJson(data);
  }

  Future<PostModel> patchPost(int id, Map<String, dynamic> body) async {
    final data = await api.patch("posts/$id", data: body);
    return PostModel.fromJson(data);
  }

  Future<void> deletePost(int id) async {
    await api.delete("posts/$id");
  }
}
