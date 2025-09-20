import 'package:depi/Fetures/posts/presentation/cubit/post_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/post_model.dart';
import '../../data/repo/post_repo.dart';

class PostCubit extends Cubit<PostState> {
  final PostRepository repo;
  PostCubit(this.repo) : super(PostInitial());

  void getPosts() async {
    emit(PostLoading());
    try {
      final posts = await repo.getPosts();
      emit(PostLoaded(posts));
    } catch (e) {
      emit(PostError(e.toString()));
    }
  }

  void addPost(PostModel post) async {
    try {
      await repo.createPost(post);
      getPosts();
    } catch (e) {
      emit(PostError(e.toString()));
    }
  }

  void updatePost(PostModel post) async {
    try {
      await repo.updatePost(post);
      getPosts();
    } catch (e) {
      emit(PostError(e.toString()));
    }
  }

  void deletePost(int id) async {
    try {
      await repo.deletePost(id);
      getPosts();
    } catch (e) {
      emit(PostError(e.toString()));
    }
  }
}
