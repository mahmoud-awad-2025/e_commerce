//import 'package:e_commerce/homeScreen.dart';
import 'package:e_commerce/categorypage.dart';
import 'package:e_commerce/homeScreen.dart';
import 'package:e_commerce/productDetail.dart';
import 'package:e_commerce/signIn.dart';
import 'package:e_commerce/signUp.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(myApp());
}

class myApp extends StatelessWidget {
  const myApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: // cate(),
          //details(),
          //Homescreen(),
       Signup(),
      // signin(),
    );
  }
}
