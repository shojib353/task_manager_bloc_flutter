import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager/core/dependency_injection.dart';
import 'package:task_manager/core/routes.dart';
import '../features/auth/presentation/Auth_bloc/auth_bloc.dart';
import '../features/home/presentation/home_bloc/home_bloc.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<HomeBloc>(
          create: (context) => getIt<HomeBloc>()..add(LoadedHomeEvent()),
        ),
        BlocProvider<AuthBloc>(
          create: (context) => getIt<AuthBloc>()..add(InitialAuthEvent()), // ✅ make AuthBloc available globally
        ),
      ],
      child: MaterialApp.router(
        routerConfig: appRouter,
      ),
    );
  }
}
