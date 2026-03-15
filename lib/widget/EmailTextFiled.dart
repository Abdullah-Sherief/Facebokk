import 'package:flutter/material.dart';
import '../AppColors.dart';

class Email extends StatefulWidget {

  static GlobalKey<FormState> formstate =GlobalKey();
  @override
  State<Email> createState() => _EmailState();
}

class _EmailState extends State<Email> {
  @override
  Widget build(BuildContext context) {
    return Form(
      key: Email.formstate,
      child: TextFormField(
        autovalidateMode: AutovalidateMode.always,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Email is required';
          }
          var emailRegex = RegExp(
            r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
          );

          if (!emailRegex.hasMatch(value)) {
            return 'invalid Email';
          }
        },
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
        decoration: InputDecoration(
          filled: true,
          fillColor: Appcolors.white,
          hintText: "Mobile Number or Email Address",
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
