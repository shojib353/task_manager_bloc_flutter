import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:task_manager/features/auth/presentation/widgets/custom_button.dart';

import '../widgets/text_slider.dart';

class InitialScreen extends StatelessWidget {
  const InitialScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Get screen height and width
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: screenHeight*0.3,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/auth_assets/amico.png'),
                    fit: BoxFit.contain, // cover the whole screen
                  ),
                ),
              ),

              TextSlider(
                items: [
                  {'title': 'Hello', 'subtitle': 'Welcome to Flutter'},
                  {'title': 'Slider', 'subtitle': 'Using ListTile'},
                  {'title': 'Enjoy', 'subtitle': 'Building beautiful UI'},
                ] , screenHeight:   screenHeight, screenWidth: screenWidth,
              ),
              CustomButton(
                  text: 'Login',
                  backgroundColor: Color(0xFF4B7BE5),
                  textColor: Colors.white,
                  onPressed: (){context.push('/login');}),
              CustomButton(
                  text: 'Sign Up',
                  backgroundColor: Color(0xFF4B7BE5),
                  textColor: Colors.white,
                  onPressed: ()=>{})



            ],
          )
      ),
    );
  }
}
