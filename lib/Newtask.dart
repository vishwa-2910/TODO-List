import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_list/completion.dart';
import 'package:todo_list/home.dart';
import 'package:http/http.dart' as http;

class newtask extends StatefulWidget {
  int index;
   newtask({super.key,required this.index});

  @override
  State<newtask> createState() => _newtaskState();
}

class _newtaskState extends State<newtask> {

  TextEditingController task = TextEditingController();
  TextEditingController due = TextEditingController();

  List todo = [];

  post() async {

    Map<String,dynamic> data = {
      "title": task.text,
      "desp": due.text,
      "completed": false
    };

    Response response = await Dio().patch("https://apitask-d14a4-default-rtdb.firebaseio.com/todo/${widget.index}.json",data: data);


    Navigator.pop(context,'ref');
    setState(() {

    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Text("New Task",style: TextStyle(color: Colors.white),),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text("What is to be done?",style: TextStyle(color: Colors.blueAccent),),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              controller: task,
              decoration: InputDecoration(
                hintText: "Enter Task Here"
              ),
            ),
          ),
          SizedBox(height: 50,),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text("Description",style: TextStyle(color: Colors.blueAccent),),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              controller: due,
              decoration: InputDecoration(
                hintText: "Description",
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: ElevatedButton(onPressed: (){
                post();
                Navigator.pop(context);
              }, child: Text("Save")),
            ),
          ),
        ],
      ),
    );
  }
}

