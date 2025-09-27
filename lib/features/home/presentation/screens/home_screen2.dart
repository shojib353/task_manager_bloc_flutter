import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task_manager/features/auth/presentation/screens/login_screen.dart';
import 'package:task_manager/features/home/presentation/home_bloc/home_bloc.dart';

import 'home_screen.dart';

class HomeScreen2 extends StatelessWidget {
  const HomeScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          // Show different content depending on the selected index
      if(state is NavUpdatedState){
          switch (state.index) {
            case 0:
               return  HomeScreen();
            case 1:
              return const Center(child: Text('Business Content'),);
            case 2:
              return const Center(child: Text('School Content'),);
            default:
              return const Center(child: Text('Unknown Content'),);
          }
      } else {
        return  HomeScreen();

      }
        },
      ),
      bottomNavigationBar: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          int currentIndex = 0; // default

          if (state is NavUpdatedState) {
            currentIndex = state.index;
          }
          return BottomNavigationBar(
            items: const <BottomNavigationBarItem>[
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
              BottomNavigationBarItem(icon: Icon(Icons.business), label: 'Business'),
              BottomNavigationBarItem(
                icon: Stack(
                  children: [
                    Icon(Icons.school),
                    Positioned(
                      right: 10,
                      child: CircleAvatar(
                        radius: 6,
                        backgroundColor: Colors.red,
                        child: Text(
                          '30',
                          style: TextStyle(fontSize: 8, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
                label: 'School',
              ),
            ],
            currentIndex: currentIndex, // ✅ use bloc state
            selectedItemColor: Colors.amber[800],
            onTap: (index) {
              // ✅ fire event to update state
              context.read<HomeBloc>().add(NavItemClickEvent(index: index));
              // Navigate if Home is clicked

            },
          );
        },
      ),
    );
  }
}
