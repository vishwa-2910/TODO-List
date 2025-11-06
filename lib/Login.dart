
import 'dart:ui';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'Homepage.dart';
import 'LoginText.dart';
import 'SignUp.dart';


class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

  final GoogleSignIn  googleSignIn = GoogleSignIn(
    clientId:
    "978848636201-dfoljmdu7o39egs5acdm3cbn2uute74l.apps.googleusercontent.com",
  );
  static Future<User?> signInWithGoogle(BuildContext context) async {
    FirebaseAuth _auth = FirebaseAuth.instance;
    try {
      UserCredential userCredential;
      if (kIsWeb) {
        var googleProvider = GoogleAuthProvider();
        userCredential = await _auth.signInWithPopup(googleProvider);
      } else {
        GoogleSignInAccount googleUser = (await GoogleSignIn().signIn())!;
        final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;
        final googleAuthCredential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );
        userCredential = await _auth.signInWithCredential(googleAuthCredential);
      }
      final user = userCredential.user;
      if (user != null) {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>durr()));

      }
    } catch (e) {
      print(e);
    }
  }
  bool show = false;
  bool showw = false;

  vis()
  {
    setState(() {
      email.text.isNotEmpty  && password.text.isNotEmpty ? show = true : show =false;
    });
  }


  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  Future<void> logned() async{
    try{
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email.text,
        password: password.text,
      );
      Navigator.push(context, MaterialPageRoute(builder: (context)=> durr()));
    }catch(e){
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("$e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("LOGIN PAGE",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25,color: Colors.white),)),
        backgroundColor: Colors.blueAccent,
      ),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          color: CupertinoColors.systemBlue
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 350,
              width: 400,
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage("assets/img.png"),fit: BoxFit.fill),
                border: Border.all(),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 30,),
                  Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ipl(
                        ctrl: email,
                        preicon: Icon(Icons.mail),
                        color: Colors.black,
                        textt: "enter your email",

                        validator: (i) {
                          if (!RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(i!)) {
                            return "Please enter your email";
                          }
                          return null;
                        }, show: true,
                      )
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextFormField(
                      obscureText: !showw,
                      controller: password,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.password),
                        suffixIcon: IconButton(
                          onPressed: (){
                            setState(() {
                              showw = !showw;
                            });
                          },
                          icon: Icon(showw ? Icons.visibility_off :Icons.visibility),
                        ),
                        hintText: "enter password",
                        border: OutlineInputBorder(),
                      ),
                      validator: (n){
                        if(n!.length < 6){
                          return "please enter valid password";
                        }
                      },
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: OutlinedButton(onPressed:logned, child: Text("Login",style: TextStyle(color: Colors.white),)),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: OutlinedButton(onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=> signup())
                          );
                        }, child: Text("Sign Up",style: TextStyle(color: Colors.white),)),
                      ),
                    ],
                  ),
                  ElevatedButton(onPressed: ()async{
                    signInWithGoogle(context);
                  }, child: Text("Sign in with google")),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
// class GoogleAuthService {
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//
//   Future<User?> signInWithGoogle() async {
//     try {
//       GoogleAuthProvider authProvider = GoogleAuthProvider();
//       UserCredential userCredential = await _auth.signInWithPopup(authProvider);
//       return userCredential.user;
//     } catch (e) {
//       print("Error signing in: $e");
//       return null;
//     }
//   }
// }