import 'package:flutter/material.dart';

import '../core/widgets/login_custom_elevated_button.dart';


class LoginScreen extends StatelessWidget {
 static const String routeName = "login";

  @override
  Widget build(BuildContext context)=>
      Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 130,),
              Text("Gaussian\nElimintaion\nsolver",textAlign: TextAlign.center,style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.blue
              ),),
              SizedBox(height: 300,),
              CustomElevatedButton(text: "2 variables", arguments: "0",),
              SizedBox(height: 20,),
              CustomElevatedButton(text: "3 variables", arguments: "1",),
              SizedBox(height: 20,),
              CustomElevatedButton(text: "4 variables", arguments: "2",),
            ],
          ),
        ),

      );
}
