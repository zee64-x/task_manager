// Main entry point for Task Manager application
import 'dart:io';

import 'package:task_manager/task.dart';

void main(List<String> arguments) {
  // Display welcome message
  print('Welcome to Task Manager CLI!');
  print('Dart version: ${getDartVersion()}');
  
  // Initialize application
  runApp();
}

// Returns Dart runtime version information
String getDartVersion() {
  return 'Dart ${Platform.version.split(' ')[0]}';
}

// Main application logic
void runApp() {
  // Create a task without due date
  final task1 = Task(
    id: '1',
    title: 'Learn Dart Basics',
  );
  
  // Create a task with due date
  final task2 = Task(
    id: '2',
    title: 'Build Flutter App',
    description: 'Create a todo app',
    dueDate: DateTime.now().add(Duration(days: 7)),
  );
  
  print(task1);
  print(task2);
  print('Task 1 overdue: ${task1.isOverdue()}');
  print('Task 2 overdue: ${task2.isOverdue()}');
}

