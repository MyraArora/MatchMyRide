import 'package:flutter/material.dart';
import '../constant.dart';




Widget exitDialogue({
  VoidCallback? onTapYes,
  VoidCallback? onTapNo,
  required dynamic context,
}){
  return AlertDialog(
    contentPadding: const EdgeInsets.fromLTRB(20, 20, 5, 0),
    actionsPadding: const EdgeInsets.only(bottom: 2,top: 15),
    surfaceTintColor: primaryColor,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    ),

    title: const Text(
      'Exit',
      style: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w500,
        color: black,
      ),
    ),
    content: const Padding(
      padding: EdgeInsets.only(right: 10),
      child: Text(
        'Are you sure, you want to Exit ?',
        style: TextStyle(
          fontSize: 14,
          color: black,
        ),
      ),
    ),
    //ok button
    actions: [
      TextButton(
        onPressed: onTapNo,
        child: const Text(
          'No',
          style: TextStyle(
            color: primaryColor,
          ),
        ),
      ),
      TextButton(
        onPressed: onTapYes,
        child: const Text(
          'Yes',
          style: TextStyle(
            color: primaryColor,
          ),
        ),
      ),
    ],
  );
}