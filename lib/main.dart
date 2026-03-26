import 'package:flutter/material.dart';
import 'package:web_api/screens/users_screen.dart';

void main() {
  runApp(WebApiApp());
}

class WebApiApp extends StatelessWidget {
  const WebApiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: UsersScreen());
  }
}
