import 'package:flutter/material.dart';

import '../constant.dart';





Widget authButton({
  VoidCallback? onPressed,
  required String buttonText,
  double? height = 50,
  required double width,
}){
  return SizedBox(
    height: height,
    width: width,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        disabledBackgroundColor: canvasColor,
      ),
      onPressed: onPressed,
      child: Text(
        buttonText,
        style: const TextStyle(
          color: white,
          fontSize: 14,
        ),
      ),
    ),
  );
}