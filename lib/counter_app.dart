import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CounterApp extends StatefulWidget {
  const CounterApp({super.key});

  @override
  State<CounterApp> createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> {
  TextEditingController Task = TextEditingController();
  List TodoList = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 300,
                  child: TextFormField(
                    controller: Task,
                    decoration: InputDecoration(
                      label: Text('Add Tasks'),
                      border: OutlineInputBorder()
                    ),
                  ),
                ),
                CircleAvatar(
                  child: IconButton(onPressed: () {
                    setState(() {
                      TodoList.add({'Task' :Task.text,'ischecked' : false});
                    });
                  }, icon: Icon(Icons.add)),
                ),
                CircleAvatar(
                  child: IconButton(onPressed: () {
                    setState(() {
                      TodoList.clear();
                      Task.clear();
                    });
                  }, icon: Icon(Icons.reset_tv)),
                )
              ],
            ),
            Expanded(
              child: ListView.builder(itemBuilder: (context, index) {
                return ListTile(
                  leading: Checkbox(value: TodoList[index]['ischecked'], onChanged: (value) {
                    setState(() {
                      if(value == false){
                        TodoList[index]['ischecked'] = false;
                      }else{
                        TodoList[index]['ischecked'] = true;
                      }
                    });
                  },),
                  title: Text(TodoList[index]['Task']),
                );
              },
              itemCount: TodoList.length,
              ),
            )
          ],
        ),
      ),
    );
  }
}
