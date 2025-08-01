import 'package:flutter/material.dart';
import 'package:ticket_booking/splash.dart';
//import 'package:ticket_booking/splash.dart';
import 'package:ticket_booking/views/homepage.dart';



/*
void main(){
  
  runApp(MyApp());
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home:UserPage(),);
  }
}

*/

void main() {
  runApp(const MovieTixApp());
}


class MovieTixApp extends StatelessWidget {
  const MovieTixApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        primarySwatch: Colors.blue,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.black),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}