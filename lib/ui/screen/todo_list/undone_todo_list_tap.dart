import 'package:flutter/cupertino.dart';


import '../../../intities/todo.dart';
import '../../widgets/toto_item.dart';

class UnDoneTodoListTap extends StatelessWidget {
  const UnDoneTodoListTap({super.key, required this.todoList, required this.onDelete, required this.onStatusChange, required todo});
  final List<Todo> todoList;
  final Function(int) onDelete;
  final Function(int) onStatusChange;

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
