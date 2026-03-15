
import 'package:flutter/material.dart';

import '../AppColors.dart';

class PasswordTextFiled extends StatefulWidget {
  static GlobalKey<FormState> formstate1 =GlobalKey();
  const PasswordTextFiled({super.key});

  @override
  State<PasswordTextFiled> createState() => _PasswordTextFiledState();
}
bool hide=true;
class _PasswordTextFiledState extends State<PasswordTextFiled> {
  @override
  Widget build(BuildContext context) {
    return Form(
      key: PasswordTextFiled.formstate1,
      child: TextFormField(
        autovalidateMode: AutovalidateMode.always,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Password is required';
          }
          if (value.length < 8) {
            return 'Password must be at least 8 characters';
          }
          final passwordRegex = RegExp(
            r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]+$',
          );

          if (!passwordRegex.hasMatch(value)) {
            return 'Password must contain uppercase, lowercase, number and special character';
          }
        },
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
        obscureText: hide,
        decoration: InputDecoration(
          filled: true,
          suffixIcon: IconButton(
            icon: Icon(hide ? Icons.visibility_off : Icons.visibility),
            onPressed: () {
              setState(() {
                hide = !hide;
              });
            },
          ),

          fillColor: Appcolors.white,
          hintText: "Password",
          hintStyle: TextStyle(color: Appcolors.gray, fontSize: 16),
          border: OutlineInputBorder(
            borderSide: BorderSide(width: 2, color: Appcolors.gray),
            borderRadius: BorderRadius.circular(16),
          ),

          contentPadding: EdgeInsets.all(16),

          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Appcolors.gray, width: 2),
            borderRadius: BorderRadius.circular(16),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Appcolors.red, width: 2),
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        cursorColor: Appcolors.blue,
      ),
    );
  }
}
