import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:dio/dio.dart';
import 'package:http/http.dart' hide Response;


class complete extends StatefulWidget {
  int index;
   complete({super.key,required this.index});

  @override
  State<complete> createState() => _completeState();
}

class _completeState extends State<complete> {

  List todolist = [];

  Future<void> get() async{
     Response response= await Dio().get("https://apitask-d14a4-default-rtdb.firebaseio.com/todo.json");

     todolist = response.data;
     setState(() {

     });
  }

  @override
  void initState() {
    get();
    super.initState();
  }

  del() async {
    Response response = await Dio().delete(
        "https://apitask-d14a4-default-rtdb.firebaseio.com/todo/${widget.index}.json");

    Navigator.pop(context,'ref');
    setState(() {});
  }

  sdd() {
    showDialog(
      context: context,
      builder: (context) =>
          AlertDialog(
            title: Text("Delete Item",
                style:
                TextStyle(fontWeight: FontWeight.bold, color: Colors.pink)),
            content: Text(
                "Are you want to delete?"),
            actions: [
              TextButton(
                child: Text("Cancel"),
                onPressed: () => Navigator.pop(context),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                onPressed: del,
                child: Text("Delete",
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.white)),
              ),
            ],
          ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Task Completion",style: TextStyle(
          fontSize: 25,
          color: Colors.white
        ),),
        backgroundColor: Colors.blueAccent,
      ),
      body: RefreshIndicator(
        onRefresh: get,
        child: ListView.builder(
            itemCount: todolist.length,
            itemBuilder: (BuildContext,index){
              return todolist[index] is Map && (todolist[index]['completed'])?Card(
                child: ListTile(
                  title: Text(todolist[index]['title'] ?? ''),
                  subtitle: Text(todolist[index]['desp'] ?? ''),
                  onLongPress: (){
                    sdd();
                  },
                ),
              ): SizedBox();
            }),
      ),
      backgroundColor: CupertinoColors.systemBlue,
    );
  }
}
