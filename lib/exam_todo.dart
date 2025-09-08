import 'package:flutter/material.dart';

class todoExam extends StatefulWidget {
  const todoExam({super.key});

  @override
  State<todoExam> createState() => _todoExamState();
}

class _todoExamState extends State<todoExam> {
  TextEditingController controller=TextEditingController();
  List<String> todoList=[];

  void initState(){
    super.initState();
  }

  void addTodoList(){
    setState(() {
      todoList.add(controller.text);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Todo Exam"),backgroundColor: Colors.blue,centerTitle: true,),
      body: ListView.builder(itemCount: todoList.length,itemBuilder:(context,index){
        return Container(
          height: 250,
          width: 250,
          
        );
      }
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        showModalBottomSheet(context: context, builder: (BuildContext context){
          return Container(
            height: 250,
            width: 300,
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                children: [
                  TextField(decoration: InputDecoration(labelText: "add todo list"),),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      ElevatedButton(onPressed: (){addTodoList();Navigator.pop(context);}, child: Text("Add")),
                      SizedBox(width: 5,),
                      ElevatedButton(onPressed: (){Navigator.pop(context);
                      }, child: Text("cancel"))
                    ],
                  )
                ],
              ),
            ),
          );
        });
        
      },child: Text("+"),
      
      ),
      
  );
  }
}