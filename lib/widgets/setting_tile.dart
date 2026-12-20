import 'package:flutter/material.dart';
import 'package:remixicon/remixicon.dart';

import '../constant.dart';




Widget settingTile({
  required String title,
  required String subTitle,
  required IconData icon,
  required Color color,
  VoidCallback? onTap,
}){
  return Container(
    margin: const EdgeInsets.only(bottom: 15),
    decoration: BoxDecoration(
      color: white,
      borderRadius: BorderRadius.circular(10),
    ),
    child: ListTile(
      onTap: onTap,
      splashColor: Colors.transparent,
      hoverColor: Colors.transparent,
      focusColor: Colors.transparent,
      dense: false,
      title: Text(
        title,
        style: const TextStyle(
          color: black,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitle: Text(
        subTitle,
        style: TextStyle(
          color: black.withOpacity(0.6),
          fontSize: 12,
        ),
      ),
      leading: Icon(
        icon,
        size: 18,
        color: primaryColor,
      ),
      trailing: const Icon(
        Remix.arrow_right_s_line,
        color: black,
        size: 20,
      ),
    ),
  );
}