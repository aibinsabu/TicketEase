import 'dart:async';

import 'package:flutter/material.dart';
import 'package:ticket_booking/signin.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState(){
    super.initState();

    Timer(const Duration(seconds: 3),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const Signin()),);
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[900],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.confirmation_num_rounded, color: Colors.white, size: 100,),
            const SizedBox(height: 20),
            const Text(
              "TicketEase",style: TextStyle(
                color: Colors.white,fontSize: 28,fontWeight: FontWeight.bold,letterSpacing: 2,
              ),
            )
          ],
        ),
      ),
    );
  }
}