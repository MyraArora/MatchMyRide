import 'package:flutter/material.dart';
import 'package:remixicon/remixicon.dart';

import '../constant.dart';





Widget editButton({
  required dynamic context,
  VoidCallback? onTap,
}){
  return Tooltip(
    message: "Edit DP",
    child: GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 5, bottom: 5),
        height: 30,
        width: 30,
        decoration: BoxDecoration(
          color: scaffoldBackgroundColor,
          borderRadius: BorderRadius.circular(100),
          border: Border.all(
            color: primaryColor,
          ),
        ),
        child: const Center(
          child: Icon(
            Remix.camera_line,
            color: primaryColor,
            size: 15,
          ),
        ),
      ),
    ),
  );
}