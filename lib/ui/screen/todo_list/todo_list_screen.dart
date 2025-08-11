import 'package:flutter/material.dart';
import 'package:to_do/ui/screen/add_new_todo_screen.dart';
import 'package:to_do/ui/screen/todo_list/all_todo_list_tap.dart';
import 'package:to_do/ui/screen/todo_list/done_todo_list_tap.dart';
import 'package:to_do/ui/screen/todo_list/undone_todo_list_tap.dart';

import '../../../intities/todo.dart';
import '../../widgets/toto_item.dart';

class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key});

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen>
    with SingleTickerProviderStateMixin{
  List<Todo> _todoList = [];
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('ToDo List'),
          bottom: TabBar(tabs:
          [
            Tab(text: 'All',),
            Tab(text: 'Undone',),
            Tab(text: 'Done',),

          ]
          ),
        ),
        body: TabBarView(children: [
          AllTodoListTap(
            onDelete: (int index) { _deleteTodo(index); },
            onStatusChange: (int index) { _toggleTodoStatus(index); },
            todo: null, todoList: _todoList,),
          UnDoneTodoListTap(
              onDelete: (int index) { _deleteTodo(index); },
            onStatusChange: (int index) { _toggleTodoStatus(index); },
            todo: null, todoList: _todoList.where((item) => item.isDone == false).toList()),
          DoneTodoListTap(
              onDelete: (int index) { _deleteTodo(index); },
              onStatusChange: (int index) { _toggleTodoStatus(index); },
              todo: null, todoList: _todoList.where((item) => item.isDone == true).toList()),

        ]),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context){
              return AddNewTodoScreen(onAddTodo: _addNewTodo,);
            }));
          },label: Text('Add'),icon: Icon(Icons.add),),

      ),
    );
  }
  
  //For Add new TODO
  void _addNewTodo(Todo todo){
    _todoList.add(todo);
    if(mounted){
      setState(() {});
    }
  }
  //For remove TODO
  void _deleteTodo(int index){
    _todoList.removeAt(index);
    if(mounted){
      setState(() {});
    }
  }
  //For Undone Done TODO
  void _toggleTodoStatus(int index){
    _todoList[index].isDone = !_todoList[index].isDone;
    if(mounted){
      setState(() {});
    }
  }
}


