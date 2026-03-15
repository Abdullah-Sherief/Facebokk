import 'package:flutter/material.dart';

import '../AppColors.dart';
import '../assets.dart';

class Posts extends StatelessWidget {
  const Posts({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Divider(color: Appcolors.gray ,height: 4,),
        SizedBox(height: 10,),
        ListTile(
          leading: Container(
            height: 53,
            width: 53,
            child: Image.asset(Assets.Route_profile,),
          ),
          title: Text("Route",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500),),
          subtitle: Row(
            children: [
              Text("8h.",style: TextStyle(color: Appcolors.gray),),
              Icon(Icons.public,color: Appcolors.gray,size: 12,)
            ],
          ),
          trailing: Icon(Icons.more_horiz,color: Appcolors.black,),
        ),
        Container(
          alignment: Alignment.bottomRight,
          decoration: BoxDecoration(

              image: DecorationImage(fit: BoxFit.cover,
                  image: AssetImage(Assets.route_image,))
          ),
          height: 271,
          child: Row(
            children: [
              SizedBox(width: 8,),
              Icon(Icons.favorite_border_outlined,),
              SizedBox(width: 8,),
              Icon(Icons.chat_bubble_outline_outlined,),
              SizedBox(width: 8,),
              Icon(Icons.near_me_outlined,),
              SizedBox(width: 255,),
              Expanded(child: Icon(Icons.bookmark_border_outlined,)),
            ],
          ),

        ),
      ],
    );
  }
}
