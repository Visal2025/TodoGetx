import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:todo_getx/todo_screen.dart';

void main() {
  runApp(GetMaterialApp(
    home: TodoScreen(),
    debugShowCheckedModeBanner: false,
  ));
}

