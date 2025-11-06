import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:todo_list/home.dart';

class tsk extends StatefulWidget {
  int index;
  String desp;
  String title;

  tsk({super.key, required this.index, required this.title, required this.desp});

  @override
  State<tsk> createState() => _tskState();
}

class _tskState extends State<tsk> {
  List todo = [];
  int? selectedValue;

  Future<void> com() async {
    Map<String, dynamic> data = {"completed": true};
    Response response = await Dio().patch(
        "https://apitask-d14a4-default-rtdb.firebaseio.com/todo/${widget.index}.json",
        data: data);
    todo = response.data;

    Navigator.pop(context,'ref');
    setState(() {});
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
        title: Text(
          "Bending Task",
          style: TextStyle(color: Colors.white, fontSize: 25),
        ),
        backgroundColor: Colors.blueAccent,
      ),
      backgroundColor: CupertinoColors.systemBlue,
      body: RefreshIndicator(
        onRefresh: com,
        child: ListView.builder(
          itemCount: 1, // ippo single task ku mattum
          itemBuilder: (BuildContext context, int index) {
            return GestureDetector(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>dur()));
              },
              child: Card(
                child: ListTile(
                  title: Text("${widget.title}"),
                  subtitle: Text("${widget.desp}"),
                  trailing: Radio<int>(
                    value: widget.index,
                    groupValue: selectedValue,
                    onChanged: (int? value) {
                      setState(() {
                        selectedValue = value;
                      });
                      com();
                      Navigator.pop(context);
                    },
                  ),
                  onLongPress: (){
                    sdd();
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}


// Radio<int>(
// value: widget.index,
// groupValue: selectedValue,
// onChanged: (int? value) {
// setState(() {
// selectedValue = value;
// });
// del();
// },
// ),