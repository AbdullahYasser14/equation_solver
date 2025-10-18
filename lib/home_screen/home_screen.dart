import 'package:flutter/material.dart';
import 'body/four_var_body.dart';
import 'body/three_var_body.dart';
import 'body/two_var_body.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "home";

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // لستة فيها كل الـ Widgets
  final List<Widget> body = [
    TwoVarBody(),
    ThreeVarBody(),
    FourVarBody(),
  ];

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as String;

    int index = int.parse(args);

    return Scaffold(
      backgroundColor: Colors.white,
      body: body[index],
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(onPressed: Navigator.of(context).pop, icon: Icon(Icons.arrow_back)),
      ),
    );
  }
}

