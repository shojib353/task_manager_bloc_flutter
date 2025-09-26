import 'package:go_router/go_router.dart';
import 'package:task_manager/features/auth/presentation/screens/initial_screen.dart';
import 'package:task_manager/features/auth/presentation/screens/login_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes:[
    GoRoute(
      path: '/',
      name: 'initial',
      builder: (context,state) => const InitialScreen(),
    ),

    GoRoute(path: '/login', builder: (context, state) => LoginScreen()),
    // GoRoute(path: '/signup', builder: (context, state) => SignupScreen()),

  ],
);