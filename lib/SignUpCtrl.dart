import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:todo_list/Homepage.dart';



class SignCtrl{

  static Future<void> sig(
      {
        required BuildContext context,
        required  String email,
        required String password,
      }
      ) async {
    {
      try {
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: email,
          password: password,

        );
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => durr()));
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("$e")));
      }
    }

  }

}