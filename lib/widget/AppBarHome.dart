
import 'package:flutter/material.dart';

import '../AppColors.dart';
import '../assets.dart';

class Appbarhome extends StatelessWidget implements PreferredSizeWidget {
  const Appbarhome({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      bottom: TabBar(
          dividerColor: Appcolors.gray,
          dividerHeight: 2,
          labelColor: Appcolors.blue,
          indicatorColor: Appcolors.blue,
          tabs: [
            Tab(icon: Icon(Icons.home_filled),),
            Tab(icon: Icon(Icons.ondemand_video),),
            Tab(icon: Icon(Icons.storefront_outlined),),
            Tab(icon: Icon(Icons.person_pin),),
            Tab(icon: Icon(Icons.notifications),),
            Tab(icon: Image.asset(Assets.messiIcon),),
          ]),
      backgroundColor: Appcolors.white,
      title: SizedBox(
          width: 156,
          height: 36,
          child: Image.asset(Assets.Facebook_text,alignment:Alignment.centerLeft ,)),
      actions: [
        IconButton(onPressed: (){}, icon: SizedBox(height: 26,width: 26, child: Image.asset(Assets.PlusIcon))),
        IconButton(onPressed: (){}, icon: SizedBox(height: 22,width: 22,child: Image.asset(Assets.SearchIcon))),
        IconButton(onPressed: (){}, icon: SizedBox(height: 22,width: 22,child: Image.asset(Assets.MessengerIcon))),
      ],
    ) ;
  }

  @override

  Size get preferredSize => Size(393, 110);
}
