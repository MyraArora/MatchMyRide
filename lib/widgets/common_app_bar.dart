import 'package:flutter/material.dart';
import 'package:remixicon/remixicon.dart';





PreferredSizeWidget commonAppBar({
  required String title,
  List<Widget>? actions,
  PreferredSizeWidget? bottom,
}){
  return AppBar(
    automaticallyImplyLeading: false,
    bottom: bottom,
    leading: Builder(
      builder: (context) {
        return IconButton(
          icon: const Icon(
            Remix.arrow_left_s_line,
          ),
          onPressed: (){
            Navigator.pop(context);
          },
        );
      }
    ),
    title: Text(
      title,
    ),
    actions: actions,
  );
}