// ignore_for_file: use_build_context_synchronously, must_call_super

import 'package:flutter/material.dart';
import 'package:thai_hotline_app/views/home_ui.dart';

class SplashScreenUi extends StatefulWidget {
  const SplashScreenUi({super.key});

  @override
  State<SplashScreenUi> createState() => _SplashScreenUiState();
}

class _SplashScreenUiState extends State<SplashScreenUi> {

  @override
  void initState(){
    Future.delayed(Duration(seconds: 3), (){
      Navigator.pushReplacement(
        context, 
        MaterialPageRoute(
          builder: (context) => HomeUi()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[200],
      body: Stack(
        children: [
          Center(
            child: Column(
              children: [
                SizedBox(height: 250),
                Center(
                  child: Image.asset('assets/images/logo.jpg', width: 250),
                ),

                SizedBox(height: 20),

                Text(
                  'Thai Hotline',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'สายด่วนไทย',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 20),

                CircularProgressIndicator(
                  color: Colors.black,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
