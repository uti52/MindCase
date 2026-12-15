import 'package:flutter/material.dart';

import '../../screens/Login/Login2.dart';
import '../../screens/Login/Login3.dart';
import '../../screens/Register/Register.dart';
import '../../screens/Register/Register2.dart';
import '../../screens/Register/Register3.dart';
import '../../screens/Home/home_screen.dart';
import '../../screens/Lobby/lobby_screen.dart';
import '../../screens/Case/case_screen.dart';
import '../../screens/Result/result_screen.dart';
import '../../screens/Profile/profile_screen.dart';

import '../../services/auth_service.dart';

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
  static const profile = '/Profile';

  static Widget protect(Widget page) {
    return auth.loggedIn ? page : const Login3();
  }

  static Map<String, WidgetBuilder> get routes => {
    login2: (_) => const Login2(),
    login3: (_) => const Login3(),
    register: (_) => const Register(),
    register2: (_) => protect(const Register2()),
    register3: (_) => protect(const Register3()),
    home: (_) => protect(const HomeScreen()),
    lobby: (_) => protect(const LobbyScreen()),
    play: (_) => protect(const CaseScreen()),
    result: (_) => protect(const ResultScreen()),
    profile: (_) => protect(const ProfileScreen()),
  };

  static Route<dynamic> generateRoute(RouteSettings settings) {
    final builder = routes[settings.name] ?? routes[login2]!;

    return PageRouteBuilder(
      settings: settings,

      transitionDuration: const Duration(milliseconds: 350),

      reverseTransitionDuration: const Duration(milliseconds: 250),

      pageBuilder: (context, animation, secondaryAnimation) {
        return builder(context);
      },

      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        if (MediaQuery.of(context).disableAnimations) {
          return child;
        }

        final curved = animation.drive(CurveTween(curve: Curves.easeOutCubic));

        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(.04, 0),
              end: Offset.zero,
            ).animate(curved),
            child: child,
          ),
        );
      },
    );
  }
}
