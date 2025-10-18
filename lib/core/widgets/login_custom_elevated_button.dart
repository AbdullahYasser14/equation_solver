import 'package:flutter/material.dart';

import '../../home_screen/home_screen.dart';

class CustomElevatedButton extends StatelessWidget {
  CustomElevatedButton({required this.text,required this.arguments});

  String text;
  String arguments;


  @override
  Widget build(BuildContext context) => ElevatedButton(
    onPressed: () {
      Navigator.pushNamed(context, HomeScreen.routeName,arguments: arguments);
    },
    child: Text(text),
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      padding: EdgeInsets.symmetric(vertical: 15),
      textStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}
