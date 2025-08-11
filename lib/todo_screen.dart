import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo_getx/todo_controller.dart';

class TodoScreen extends StatefulWidget {
   

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  TextEditingController taskcontroller=TextEditingController();
    
  @override
  Widget build(BuildContext context) {
  final TodoController t=Get.put(TodoController());
    return Scaffold(
      appBar: AppBar(
        title: Text("Todo App"),
        backgroundColor: Colors.blue,
      ),
      body: Obx(()=>
        t.taskList.isEmpty?
      Center(child: Text("no tasks added yet"))
      :ListView.builder(
        itemCount: t.taskList.length,
        itemBuilder: (context,index){
          return ListTile(
            leading: 
            Checkbox(value: t.taskList[index]['isDone'], 
            onChanged: (value){
              t.toggleTask(index);
            }),
            title: Text(t.taskList[index]['task'],
            style: TextStyle(
              decoration: t.taskList[index]['isDone']?
              TextDecoration.lineThrough:TextDecoration.none)),
              trailing: IconButton(onPressed: (){
                t.deleteTask(index);
              }, icon: Icon(Icons.delete)));
              
          }),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (BuildContext context) {
              return Container(
                padding: EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min, 
                  children: [
                    TextField(
                      controller: taskcontroller,
                      decoration: InputDecoration(border: OutlineInputBorder()),
                    ),
                    SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            if(taskcontroller.text.isNotEmpty){
                              t.addTask(taskcontroller.text);
                              taskcontroller.clear();
                              Navigator.pop(context);
                            }
                          },
                          child: Text("Add"),
                        ),
                        SizedBox(width: 10),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text("Cancel"),
                        )],
                    ),
                  ],
                ));
            },
          );
        },
        child: Text("+"),
      ),
    );
  }
}
