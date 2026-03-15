import 'package:flutter/material.dart';
import '../AppColors.dart';
import 'EmailTextFiled.dart';
import 'PasswordTextFiled.dart';

class Loginbutton extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        if(Email.formstate.currentState!.validate()&&PasswordTextFiled.formstate1.currentState!.validate()) {
          Navigator.pushReplacementNamed(context,"home");
        }
      },

      style: ElevatedButton.styleFrom(
        alignment: Alignment.center,
        backgroundColor: Appcolors.blue,
        foregroundColor: Appcolors.white,
        overlayColor: Colors.transparent,
        padding: EdgeInsets.all(16),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: Appcolors.blue),
        ),
      ),
      child: Text("Login", style: TextStyle(fontSize: 20, color: Appcolors.white)),
    );
  }
}
