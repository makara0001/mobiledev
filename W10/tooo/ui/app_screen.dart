import 'package:flutter/material.dart';
import 'package:test_smt/CODE/tooo/data/services/auth_service.dart';
import 'package:test_smt/CODE/tooo/ui/scores_screen.dart';
import 'auth_screen.dart';

class AppScreen extends StatefulWidget {
  const AppScreen({super.key});

  @override
  State<AppScreen> createState() => _AppScreenState();
}

class _AppScreenState extends State<AppScreen> {
  AuthenticationService global = AuthenticationService.instance;

  void onLogin() {
    setState(() {});
  }

  Widget get content {
    // if logged in -> Display ScoresScreen
    bool isLoggedIn = global.isLoggedIn;
    if (isLoggedIn ) {
      return ScoresScreen(global:global,);
    } else{
      return AuthScreen(onLogin:onLogin, global: global,);
    }

    // otherwise -> DisplayAuthScreen
  }

  @override
  Widget build(BuildContext context) {
    return content;
  }
}
