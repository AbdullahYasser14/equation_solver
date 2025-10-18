import 'package:flutter/material.dart';


class HomeCustomButton extends StatelessWidget {
  HomeCustomButton({required this.text,required this.onPressed});

  String text;
  Function onPressed;

  @override
  Widget build(BuildContext context) => ElevatedButton(
    onPressed: () {
      onPressed;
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
