
import 'package:flutter/material.dart';

import '../../screens/Login/Login2.dart';
import '../../screens/Login/Login3.dart';
import '../../screens/Register/Register.dart';
import '../../screens/Register/Register3.dart';
import '../../screens/Home/home_screen.dart';
import '../../screens/Lobby/lobby_screen.dart';
import '../../screens/Case/case_screen.dart';
import '../../screens/Result/result_screen.dart';
import '../../services/auth_service.dart';

abstract final class AppRouter {
  static const login2 = '/Login2';
  static const login3 = '/Login3';
  static const register = '/Register';
  static const register3 = '/Register3';
  static const home = '/Home';
  static const lobby = '/Lobby';
  static const play = '/Case';
  static const result = '/Result';

  static Widget protect(Widget page) {
    return auth.loggedIn ? page : const Login3();
  }

  static Map<String, WidgetBuilder> get routes => {
        login2: (_) => const Login2(),
        login3: (_) => const Login3(),
        register: (_) => const Register(),
        register3: (_) => protect(const Register3()),
        home: (_) => protect(const HomeScreen()),
        lobby: (_) => protect(const LobbyScreen()),
        play: (_) => protect(const CaseScreen()),
        result: (_) => protect(const ResultScreen()),
      };
}
