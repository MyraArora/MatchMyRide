import 'package:flutter/material.dart';

import '../constant.dart';




Widget logOutDialogue({
  VoidCallback? onTapYes,
  required BuildContext context,
}){
  return AlertDialog(
    contentPadding: const EdgeInsets.fromLTRB(20, 20, 5, 0),
    actionsPadding: const EdgeInsets.only(bottom: 2,top: 15),
    backgroundColor: white,
    surfaceTintColor: primaryColor,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    ),
    title: const Text(
      'Logout',
      style: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w500,
        color: black,
      ),
    ),
    content: const Text(
      'Are you sure, you want to Logout ?',
      style: TextStyle(
        fontSize: 14,
        color: black,
      ),
    ),

    //yes no button
    actions: [
      TextButton(
        onPressed: (){
          Navigator.pop(context);
        },
        child: const Text(
          'Cancel',
          style: TextStyle(
            color: black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      TextButton(
        onPressed: onTapYes,
        child: const Text(
          'Yes',
          style: TextStyle(
            color: black,
          ),
        ),
      ),
    ],
  );
}