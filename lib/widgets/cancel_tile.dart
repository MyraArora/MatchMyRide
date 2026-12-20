import 'package:flutter/material.dart';
import 'package:remixicon/remixicon.dart';

import '../constant.dart';





Widget cancelTile({
  required String title,
  VoidCallback? onTap,
}){
  return GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.fromLTRB(10, 15, 10, 15),
      color: white,
      width: queryWidth,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          //cancel text
          Text(
            capitalFirstLetter(title),
            style: const TextStyle(
              color: primaryColor,
              fontSize: 16,
            ),
          ),

          //forword icon
          const Icon(
            Remix.arrow_right_s_line,
            size: 22,
            color: black,
          ),
        ],
      ),
    ),
  );
}