import 'package:flutter/cupertino.dart';


import '../../../intities/todo.dart';
import '../../widgets/toto_item.dart';

class AllTodoListTap extends StatelessWidget {
  const AllTodoListTap({super.key, required this.onDelete, required this.onStatusChange, required this.todo, required this.todoList});
  
  final List<Todo> todoList;
  final Function(int) onDelete;
  final Function(int) onStatusChange;

  final dynamic todo;
  

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: todoList.length,
        itemBuilder: (context,index){
          
          return Dismissible(
            key: UniqueKey(),
            onDismissed: (_){
              onDelete(index);
            },
            child: TodoItem(
              todo: todoList[index],
              onIconButtonPressed: () { 
                onStatusChange(index);
              },),
          );

        }
        );

  }
}
