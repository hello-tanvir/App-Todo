import 'package:flutter/material.dart';

import '../../intities/todo.dart';

class AddNewTodoScreen extends StatefulWidget {
  const AddNewTodoScreen({super.key, required this.onAddTodo});

  final Function(Todo) onAddTodo;

  @override
  State<AddNewTodoScreen> createState() => _AddNewTodoScreenState();
}

class _AddNewTodoScreenState extends State<AddNewTodoScreen> {
  final TextEditingController _titleTEController = TextEditingController();
  final TextEditingController _descriptionTEController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add new ToDo'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleTEController,
                decoration: InputDecoration(
                  hintText: 'Title',
                  labelText: 'Title',
                ),
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: (String? value ){
                  if(value?.trim().isEmpty ?? true){
                    return 'Enter Title';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 8,),
              TextFormField(
                controller: _descriptionTEController,
                decoration: InputDecoration(
                  hintText: 'Description',
                  labelText: 'Description',
                ),
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: (String? value ){
                  if(value?.trim().isEmpty ?? true){
                   return 'Enter your Description';
                  }
                  return null;
                },
                maxLength: 200,
              ),
              const SizedBox(height: 16,),
              ElevatedButton(onPressed: (){
                if(_formKey.currentState!.validate()){
                  Todo todo = Todo(_titleTEController.text.trim(),_descriptionTEController.text.trim(),DateTime.now());
                  widget.onAddTodo(todo);
                   Navigator.pop(context);
                }
              }, child: Text('Add'))

            ],
          ),
        ),
      ),
    );
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _titleTEController.dispose();
    _descriptionTEController.dispose();
  }
}
