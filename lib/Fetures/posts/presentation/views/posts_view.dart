import 'package:depi/Fetures/posts/presentation/cubit/post_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:depi/core/api/dio_consumer.dart';
import '../../data/models/post_model.dart';
import '../../data/repo/post_repo.dart';
import '../cubit/post_cubit.dart';
import '../widgets/avatar_title_row.dart';
import '../widgets/content_box.dart';

class PostsView extends StatelessWidget {
  const PostsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PostCubit(
        PostRepository(api: DioConsumer(dio: Dio())),
      )..getPosts(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("📝 Posts"),
          centerTitle: true,
          backgroundColor: Colors.teal,
        ),
        body: BlocBuilder<PostCubit, PostState>(
          builder: (context, state) {
            if (state is PostLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is PostLoaded) {
              return RefreshIndicator(
                onRefresh: () async => context.read<PostCubit>().getPosts(),
                child: ListView.builder(
                  itemCount: state.posts.length,
                  itemBuilder: (context, index) {
                    final post = state.posts[index];
                    return Card(
                      margin: const EdgeInsets.all(10),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AvatarTitleRow(title: "User ${post.userId}"),
                            const SizedBox(height: 8),
                            ContentBox(content: post.title),
                            const SizedBox(height: 6),
                            Text(post.body),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                IconButton(
                                  onPressed: () {
                                    context.read<PostCubit>().deletePost(
                                      post.id,
                                    );
                                  },
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    final updatedPost = PostModel(
                                      id: post.id,
                                      title: "${post.title} (edited)",
                                      body: post.body,
                                      userId: post.userId,
                                    );
                                    context.read<PostCubit>().updatePost(
                                      updatedPost,
                                    );
                                  },
                                  icon: const Icon(
                                    Icons.edit,
                                    color: Colors.blue,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
            } else if (state is PostError) {
              return Center(child: Text("Error: ${state.message}"));
            }
            return const SizedBox();
          },
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.teal,
          child: const Icon(Icons.add),
          onPressed: () {
            final newPost = PostModel(
              id: 0,
              title: "New Post",
              body: "Hello World",
              userId: 1,
            );
            context.read<PostCubit>().addPost(newPost);
          },
        ),
      ),
    );
  }
}
