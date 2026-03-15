import 'package:assiginments_flutter/AppColors.dart';
import 'package:flutter/material.dart';
import '../assets.dart';
import '../widget/AppBarHome.dart';
import '../widget/Posts.dart';

class Home_screen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6,
      child: Scaffold(
        appBar: Appbarhome(),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 11,vertical: 16),
                child: Row(
                  children: [
                    SizedBox( height: 43,width: 43,child: Image.asset(Assets.messiIcon)),
                    SizedBox(width: 8,),

                    SizedBox(
                      width: 160,
                      child: TextField(
                        decoration: InputDecoration(
                          // fillColor: Appcolors.red,
                          // filled: true,
                            hoverColor: Appcolors.white,
                            border: InputBorder.none,
                            hintText: "What’s in Your Mind?",
                            hintStyle: TextStyle(
                                color: Appcolors.gray
                            )
                        ),
                      ),
                    ),
                    SizedBox(width: 135,),
                    SizedBox( height: 43,width: 43,child: Icon(Icons.photo_library_outlined,color: Appcolors.green,)),
                  ],
                ),
              ),
              Divider(color: Appcolors.gray ,height: 3,),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16,horizontal: 11),
                child: SizedBox(
                  height: 210,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      spacing: 12,
                      children: [
                        SizedBox(width: 112,height: 178,child: Image.asset(height: 178,Assets.createstore)),
                        SizedBox(width: 112,height: 178,child: Image.asset(height: 178,Assets.messi)),
                        SizedBox(width: 112,height: 178,child: Image.asset(height: 178,Assets.lamineYamal)),
                        SizedBox(width: 112,height: 178,child: Image.asset(height: 178,Assets.lamineYamal)),
                      ],
                    ),
                  ),
                ),
              ),
              Divider(thickness: 2,color: Appcolors.gray ,height: 1,),
              Posts(),
              Divider(thickness: 2,color: Appcolors.gray ,height: 4,),
              Posts(),
            ],
          ),
        ),
      ),
    );
  }
}