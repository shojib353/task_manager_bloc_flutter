import 'package:go_router/go_router.dart';
import 'package:task_manager/features/auth/presentation/screens/initial_screen.dart';
import 'package:task_manager/features/auth/presentation/screens/login_screen.dart';
import 'package:task_manager/features/home/presentation/screens/home_screen.dart';

import '../features/home/presentation/screens/home_screen2.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/home2',
  routes:[
    GoRoute(
      path: '/',
      name: 'initial',
      builder: (context,state) => const InitialScreen(),
    ),

    GoRoute(path: '/login', builder: (context, state) => LoginScreen()),
    // GoRoute(path: '/signup', builder: (context, state) => SignupScreen()),
    GoRoute(path: '/home', builder: (context, state) => HomeScreen()),
    GoRoute(path: '/home2', builder: (context, state) => HomeScreen2()),

  ],
);