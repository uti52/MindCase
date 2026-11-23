import 'package:app/screens/Case/case_screen.dart';
import 'package:app/screens/Home/home_screen.dart';
import 'package:app/screens/Lobby/lobby_screen.dart';
import 'package:app/screens/Login/Login2.dart';
import 'package:app/screens/Login/Login3.dart';
import 'package:app/screens/Register/Register.dart';
import 'package:app/screens/Register/Register2.dart';
import 'package:app/screens/Register/Register3.dart';
import 'package:app/screens/Result/result_screen.dart';
import 'package:flutter/material.dart';

abstract final class AppRouter {
  static const login2 = '/Login2';
  static const login3 = '/Login3';
  static const register = '/Register';
  static const register2 = '/Register2';
  static const register3 = '/Register3';
  static const home = '/Home';
  static const lobby = '/Lobby';
  static const play = '/Case';
  static const result = '/Result';

  static Map<String, WidgetBuilder> get routes => {
        login2: (_) => const Login2(),
        login3: (_) => const Login3(),
        register: (_) => const Register(),
        register2: (_) => const Register2(),
        register3: (_) => const Register3(),
        home: (_) => const HomeScreen(),
        lobby: (_) => const LobbyScreen(),
        play: (_) => const CaseScreen(),
        result: (_) => const ResultScreen(),
      };
}