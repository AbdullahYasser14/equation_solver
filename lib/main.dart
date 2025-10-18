import 'package:flutter/material.dart';

import 'home_screen/home_screen.dart';
import 'login_screen/login_screen.dart';

void main() {
  runApp(EquationSolver());
}

class EquationSolver extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        HomeScreen.routeName: (context) => HomeScreen(),
        LoginScreen.routeName: (context) => LoginScreen(),
      },
      initialRoute: LoginScreen.routeName,
      debugShowCheckedModeBanner: false,
    );
  }
}
