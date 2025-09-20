import 'package:depi/Fetures/comments/data/repo/comment_repo.dart';
import 'package:depi/Fetures/comments/presentation/views/cubit/comments_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CommentsCubit extends Cubit<CommentsState> {
  final CommentsRepository repository;

  CommentsCubit(this.repository) : super(CommentsInitial());

  Future<void> getComments() async {
    emit(CommentsLoading());
    try {
      final comments = await repository.fetchComments();
      emit(CommentsLoaded(comments));
    } catch (e) {
      emit(CommentsError(e.toString()));
    }
  }
}
