import 'package:hive_flutter/hive_flutter.dart';

class ToDoDatabase {
  List toDoList = [];

  // ignore: unused_field
  final _myBox = Hive.box('mybox');

  //run this method if this is the 1st time ever opening this app
  void createInitialData() {
    toDoList = [
      ['Go to the gym', true],
      ['Buy groceries', false],
      ['Do homework', false],
    ];
  }

  //load the data from database
  void loadData() {
    toDoList = _myBox.get('TODOLIST');
  }

  //update the database
  void updateDataBase() {
    _myBox.put('TODOLIST', toDoList);
  }
}
