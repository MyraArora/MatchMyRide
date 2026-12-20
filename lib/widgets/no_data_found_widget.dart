import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';


import '../constant.dart';





Widget noDataFoundWidget({
  required BuildContext context,
  double heightRatio = 0.7,
}){
  return SizedBox(
    height: MediaQuery.of(context).size.height*heightRatio,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Lottie.asset(
          "assets/lottie/nodata.json",
          height: 200,
          fit: BoxFit.scaleDown,
        ),

        ///title
        const SelectionArea(
          child: Text(
            "No Data Found",
            style: TextStyle(
              color: black,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ],
    ),
  );
}