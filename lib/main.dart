import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';

import 'package:depi/Fetures/auth/data/repo/user_repo.dart'; // UserRepoFirebase
import 'package:depi/Fetures/auth/presentation/cubit/auth_cubit.dart';
import 'package:depi/Fetures/posts/data/repo/post_repo.dart';
import 'package:depi/Fetures/posts/presentation/cubit/post_cubit.dart';
import 'package:depi/core/api/dio_consumer.dart';
import 'package:depi/core/utils/Routes/app_router.dart';

import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart'; // مولّد بواسطة flutterfire configure

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);

  final userRepo = UserRepoFirebase();

  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider<UserRepo>.value(value: userRepo),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (ctx) => AuthCubit(ctx.read<UserRepo>())),
          BlocProvider(
            create: (_) =>
                PostCubit(PostRepository(api: DioConsumer(dio: Dio())))
                  ..getPosts(),
          ),
        ],
        child: const Depi(),
      ),
    ),
  );
}

class Depi extends StatelessWidget {
  const Depi({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter.router,
      debugShowCheckedModeBanner: false,
    );
  }
}
