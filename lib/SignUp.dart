import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'LoginText.dart';
import 'SignUpCtrl.dart';


class signup extends StatefulWidget {
  const signup({super.key});

  @override
  State<signup> createState() => _signupState();
}

class _signupState extends State<signup> {

  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController name = TextEditingController();
  TextEditingController number = TextEditingController();

  bool show = false;
  bool showw = false;

  vis()
  {
    setState(() {
      email.text.isNotEmpty  && password.text.isNotEmpty ? show = true : show =false;
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("SIGN UP",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.white),),
        backgroundColor: Colors.blueAccent,
      ),

      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
        color: CupertinoColors.systemBlue,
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
                  Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ipl(
                        ctrl: email,
                        preicon: Icon(Icons.mail),
                        textt: "Enter the Email",
                        color: Colors.black,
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

                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: OutlinedButton(onPressed: (){
                      SignCtrl.sig(context: context, email: email.text, password: password.text);
                    }, child: Text("Signup",style: TextStyle(color: Colors.white),)),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
