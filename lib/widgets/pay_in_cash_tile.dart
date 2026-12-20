import 'package:flutter/material.dart';
import 'package:remixicon/remixicon.dart';

import '../constant.dart';



Widget payInCashTile({
  required int seats,
  required double amount,
}){
  return Container(
    padding: const EdgeInsets.fromLTRB(0, 0, 0, 15),
    color: white,
    child: Column(
      children: [
        ListTile(
          title: const Text(
            "Pay in cash",
            style: TextStyle(
              color: black,
              fontSize: 14,
            ),
          ),
          subtitle: Text(
            "$seats seats",
            style: const TextStyle(
              color: black,
              fontSize: 14,
            ),
          ),
          trailing: Text(
            "\u20b9 ${amount.toStringAsFixed(2)}",
            style: const TextStyle(
              color: black,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        //warning
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            //warning icon
            Icon(
              Remix.error_warning_line,
              size: 22,
              color: red,
            ),

            //text
            Text(
              "Only pay the driver in cash in the car",
              style: TextStyle(
                color: red,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}