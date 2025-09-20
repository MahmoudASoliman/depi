import 'package:depi/Fetures/comments/data/models/comment_model/comment_model.dart';
import 'package:depi/core/api/api_consumer.dart';

class CommentsRepository {
  final AapiConsumer api;

  CommentsRepository({required this.api});

  Future<List<CommentModel>> fetchComments() async {
    final response = await api.get(
      'posts/1/comments',
    );

    return (response as List)
        .map((json) => CommentModel.fromJson(json))
        .toList();
  }
}
