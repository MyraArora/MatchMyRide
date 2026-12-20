import 'package:flutter/material.dart';

import '../constant.dart';



Widget donationTile({
  required double amount,
  VoidCallback? onTap,
  Color borderColor = black,
  Color backgroundColor = Colors.transparent,
}){
  return GestureDetector(
    onTap: onTap,
    child: Container(
      margin: const EdgeInsets.only(bottom: 25),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: borderColor,
        ),
      ),
      child: Center(
        child: Text(
          "\u20b9 ${amount.toStringAsFixed(0)}",
          style: const TextStyle(
            color: black,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ),
  );
}