import 'package:flutter/material.dart';
import 'screens/Login/Login2.dart';
import 'screens/Login/Login3.dart';
import 'screens/Register/Register.dart';
import 'screens/Register/Register2.dart';
import 'screens/Register/Register3.dart';    
void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const Login2(),
      routes: {
			'/Login2': (context) => const Login2(),
			'/Login3': (context) => const Login3(),
			'/Register': (context) => const Register(),
			'/Register2': (context) => const Register2(),
			'/Register3': (context) => const Register3(),
      },
    );
  }
}