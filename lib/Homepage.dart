import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_list/Login.dart';
import 'package:todo_list/Newtask.dart';
import 'package:http/http.dart' as http;
import 'package:todo_list/Task.dart';
import 'package:todo_list/completion.dart';

class durr extends StatefulWidget {
  const durr({super.key});

  @override
  State<durr> createState() => _durrState();
}

class _durrState extends State<durr> {

  bool isLoading = false;

  bool isError = false;

  List todolist = [];

  Future<void> gett() async
  {
    setState(() {
      isLoading = true;
    });
    try{
      Response response = await Dio().get("https://apitask-d14a4-default-rtdb.firebaseio.com/todo.json");

      todolist = response.data['dd'];

      isError = false;
      isLoading = false;

      setState(() {

      });
    }catch(e)
    {
      isError = true;
      isLoading = false;
      setState(() {

      });
      print(e);
    }
  }
  
  TextEditingController task = TextEditingController();
  TextEditingController due = TextEditingController();


  @override
  void initState() {
    gett();
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Todo List",style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.blueAccent,

      ),
      drawer: Drawer(
          child:ListView(
            children: [
              DrawerHeader(
                  decoration: BoxDecoration(
                    color: Colors.blueAccent,
                  ),
                  child: Text("Todo List",style: TextStyle(color: Colors.white,fontSize: 30,fontWeight: FontWeight.bold),)),
              GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>complete(index: todolist.length)));
                },
                child: ListTile(
                  leading: Icon(Icons.person),
                  title: Text("Task Completion"),
                ),
              ),
              GestureDetector(
                onTap: () async{
                  await FirebaseAuth.instance.signOut();
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Login()));

                },
                child: ListTile(
                  leading: Icon(Icons.logout),
                  title: Text("Logout",style: TextStyle(color: Colors.red),),
                ),
              )
            ],
          )

      ),
      backgroundColor: CupertinoColors.systemBlue,
      body: RefreshIndicator(
        onRefresh: gett,
        child:ListView.builder(
          itemCount: todolist.length,
            itemBuilder: (BuildContext,index){
            return Card(
              child:  todolist[index] is Map &&  !(todolist[index]['completed'])  ? ListTile(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>tsk(
                    index: index,
                    title: todolist[index]['title'],
                    desp: todolist[index]['desp'],
                  )));
                },
                title: Text(todolist[index]['title']),
                subtitle: Text(todolist[index]['desp']),
              ): SizedBox()
            );
        }),
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.push(context,
            MaterialPageRoute(builder: (context)=>newtask(index: todolist.length,))
        ).then((va){
          if(va == 'ref'){
            gett();
          }
        });

      },child: Icon(Icons.add),),

    );
  }
}
