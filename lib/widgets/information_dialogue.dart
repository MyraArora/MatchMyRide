import 'package:flutter/material.dart';

import '../constant.dart';





Widget informationDialogue({
  required String text,
  VoidCallback? onTapOk,
}){
  return Builder(
    builder: (context) {
      return AlertDialog(
        contentPadding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
        actionsPadding: const EdgeInsets.only(bottom: 2,top: 15),
        //backgroundColor: white,
        surfaceTintColor: primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),

        title: const Text(
          'Information',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w500,
            color: black,
          ),
        ),
        content: Text(
          text,
          style: const TextStyle(
            fontSize: 14,
            color: black,
          ),
        ),
        //ok button
        actions: [
          TextButton(
            onPressed: onTapOk,
            child: const Text(
              'Ok',
              style: TextStyle(
                color: black,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      );
    }
  );
}