import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:todo_list/Homepage.dart';

import 'Login.dart';

class splash extends StatefulWidget {
  const splash({super.key});

  @override
  State<splash> createState() => _splashState();
}

class _splashState extends State<splash> {

  var user = FirebaseAuth.instance.currentUser;
  @override
  void initState() {
    Future.delayed(Duration(seconds: 2),() {
      if(user !=null){
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>durr()));
      }else{
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Login()));
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Container(
        height: 500,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage("assets/img_1.png"),fit: BoxFit.fill)
        ),
      )),
    );
  }
}
