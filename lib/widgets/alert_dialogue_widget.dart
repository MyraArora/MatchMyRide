import 'package:flutter/material.dart';
import 'package:matchmyride/constant.dart';
import 'package:matchmyride/main.dart';

alertDialgueWidget({required String content, required dynamic onPressed}) {
  showDialog(
    context: navigatorKey.currentContext!,
    builder: (_) => AlertDialog(
      title: const Text("Alert!"),
      content: Text(content),
      actions: [
        MaterialButton(
          color: primaryColor,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          onPressed: onPressed,
          child: const Text(
            "Ok",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: white,
            ),
          ),
        ),
      ],
    ),
  );
}
