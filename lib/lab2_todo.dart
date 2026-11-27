import 'dart:io';
import 'package:lab2_todo/todo.dart';
import 'package:ansicolor/ansicolor.dart';


ansiColorDisabled = false;

// Наши цветные ручки
final AnsiPen greenPen = AnsiPen()..green();
final AnsiPen redPen = AnsiPen()..red();
final AnsiPen bluePen = AnsiPen()..blue();
final AnsiPen yellowPen = AnsiPen()..yellow();

void printMenu() {
  print('');
  print(yellowPen('ToDo список'));
  print('add - добавить задачу');
  print('list - показать все задачи');
  print('done - отметить выполненной');
  print('delete - удалить задачу');
  print('exit - выйти');
}

void addTodo(List<Todo> todos) {
  stdout.write('Название задачи: ');
  String? input = stdin.readLineSync();
  
  if (input == null || input.trim().isEmpty) {
    print(redPen('Ошибка: название не может быть пустым'));
    return;
  }
  
  todos.add(Todo(title: input.trim()));
  print(greenPen('Задача добавлена!'));
}

void listTodos(List<Todo> todos) {
  if (todos.isEmpty) {
    print(bluePen('Список задач пуст'));
    return;
  }
  
  print('');
  for (var todo in todos) {
    print(todo);
  }
}

void completeTodo(List<Todo> todos) {
  stdout.write('ID задачи: ');
  String? input = stdin.readLineSync();
  if (input == null) return;
  
  int? id = int.tryParse(input.trim());
  if (id == null) {
    print(redPen('Ошибка: введите число'));
    return;
  }
  
  for (var todo in todos) {
    if (todo.id == id) {
      todo.complete();
      print(greenPen('Задача отмечена выполненной!'));
      return;
    }
  }
  
  print(redPen('Задача с ID $id не найдена'));
}

void deleteTodo(List<Todo> todos) {
  stdout.write('ID задачи: ');
  String? input = stdin.readLineSync();
  if (input == null) return;
  
  int? id = int.tryParse(input.trim());
  if (id == null) {
    print(redPen('Ошибка: введите число'));
    return;
  }
  
  for (int i = 0; i < todos.length; i++) {
    if (todos[i].id == id) {
      todos.removeAt(i);
      print(greenPen('Задача удалена!'));
      return;
    }
  }
  
  print(redPen('Задача с ID $id не найдена'));
}

void main() {
  List<Todo> todos = [];
  
  while (true) {
    printMenu();
    stdout.write('> ');
    String? command = stdin.readLineSync();
    if (command == null) break;
    
    switch (command.trim()) {
      case 'add':
        addTodo(todos);
        break;
      case 'list':
        listTodos(todos);
        break;
      case 'done':
        completeTodo(todos);
        break;
      case 'delete':
        deleteTodo(todos);
        break;
      case 'exit':
        print('До свидания!');
        return;
      default:
        print('Неизвестная команда');
    }
  }
}