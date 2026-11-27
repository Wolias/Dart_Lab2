import 'dart:io';
import 'package:lab2_todo/todo.dart';
import 'package:ansicolor/ansicolor.dart';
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