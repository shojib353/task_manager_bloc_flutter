import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager/features/home/presentation/home_bloc/home_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Screen'),
      ),
      body: BlocBuilder<HomeBloc,HomeState>(builder: (context,state){
        if(state is HomeLoadingState){
          return const Center(child: CircularProgressIndicator(),);
        } else if(state is HomeSuccessState){
          return Stack(
            children: [
// Background image
              // Background image
              SizedBox.expand(
                child: Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/auth_assets/amico.png'),
                      fit: BoxFit.contain, // cover the whole screen
                    ),
                  ),
                ),
              ),

          ListView.builder(
          itemCount: state.users.length,
            itemBuilder: (context,index){
              final user = state.users[index];
              return ListTile(
                title: Text(user.name),
                subtitle: Text(user.id.toString()),
              );
            },
          )
            ],
          );
        } else if(state is HomeFailureState){
          return Center(child: Text('Error: ${state.errorMessage}'),);
        } else {
          return const Center(child: Text('Please wait...'),);
        }
      }),
    );
  }
}
