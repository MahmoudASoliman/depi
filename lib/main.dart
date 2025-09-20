import 'package:depi/Fetures/auth/data/datasources/local_user_db.dart';
import 'package:depi/Fetures/auth/data/repo/user_repo.dart';
import 'package:depi/Fetures/auth/presentation/cubit/auth_cubit.dart';
import 'package:depi/Fetures/posts/data/repo/post_repo.dart';
import 'package:depi/Fetures/posts/presentation/cubit/post_cubit.dart';
import 'package:depi/core/api/dio_consumer.dart';
import 'package:depi/core/utils/Routes/app_router.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);

  final userRepo = UserRepoImpl(LocalUserDb.instance);

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthCubit(userRepo)),
        BlocProvider(
          create: (context) =>
              PostCubit(PostRepository(api: DioConsumer(dio: Dio())))
                ..getPosts(),
        ),
      ],
      child: const Depi(),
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

// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: ColorAnimatedCircle(),
//     );
//   }
// }

// class ColorAnimatedCircle extends StatefulWidget {
//   const ColorAnimatedCircle({super.key});

//   @override
//   State<ColorAnimatedCircle> createState() => _ColorAnimatedCircleState();
// }

// class _ColorAnimatedCircleState extends State<ColorAnimatedCircle> {
//   int step = 0;

//   final List<Color> colors = [Colors.red, Colors.green, Colors.yellow];

//   final List<String> texts = ["Red", "Green", "Yellow"];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           const SizedBox(
//             height: 200,
//           ),
//           Align(
//             alignment: Alignment.topCenter,
//             child: AnimatedContainer(
//               duration: const Duration(milliseconds: 2000),
//               margin: EdgeInsets.only(top: 50.0 * step),
//               width: 120,
//               height: 120,
//               decoration: BoxDecoration(
//                 color: colors[step],
//                 shape: BoxShape.circle,
//               ),
//               child: InkWell(
//                 borderRadius: BorderRadius.circular(60),
//                 onTap: () {
//                   setState(() {
//                     if (step == colors.length - 1) {
//                       step = 0;
//                     } else {
//                       step++;
//                     }
//                   });
//                 },
//                 child: Center(
//                   child: Text(
//                     texts[step],
//                     style: const TextStyle(
//                       fontSize: 24,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
