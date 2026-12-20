import 'package:flutter/material.dart';

import '../constant.dart';





Widget upiBrandsLogo({
  required String brandName,
}){
  return Container(
    height: 55,
    width: 100,
    decoration: BoxDecoration(
      color: white,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Center(
      child: Container(
        height: 45,
        width: 75,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              "assets/images/$brandName.png",
            ),
          ),
        ),
      ),
    ),
  );
}