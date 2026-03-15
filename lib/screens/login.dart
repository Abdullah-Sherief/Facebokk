import 'package:flutter/material.dart';
import '../AppColors.dart';
import '../assets.dart';
import '../widget/EmailTextFiled.dart';
import '../widget/Loginbutton.dart';
import '../widget/PasswordTextFiled.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.white,
      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 74),
              Center(
                child: Container(
                  height: 87,
                  width: 87,
                  child: Image.asset(Assets.Facebook_Logo),
                ),
              ),
              SizedBox(height: 62),
              Email(),
              SizedBox(height: 24),
              PasswordTextFiled(),
              SizedBox(height: 40),
              Loginbutton(),
              SizedBox(height: 24),
              Center(
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    "Forgotten PassWord ?",
                    style: TextStyle(fontSize: 16, color: Appcolors.gray),
                  ),
                ),
              ),
              SizedBox(height: 224),
              ElevatedButton(
                onPressed: (){},
                style: ElevatedButton.styleFrom(
                  alignment: Alignment.center,
                  backgroundColor: Appcolors.white,
                  foregroundColor: Appcolors.white,
                  overlayColor: Colors.transparent,
                  padding: EdgeInsets.all(16),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(color: Appcolors.blue),
                  ),
                ),
                child: Text("Ceate Account", style: TextStyle(fontSize: 20, color: Appcolors.blue)),
              ),
              SizedBox(height: 10),
              Container(
                width: 94,
                height: 40,
                child: Image.asset(Assets.meta_logo),
              ),
              SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}

