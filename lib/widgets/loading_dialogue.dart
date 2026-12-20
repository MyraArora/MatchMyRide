import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../constant.dart';





Widget loadingDialogue(){
  return PopScope(
    canPop: false,
    child: AlertDialog(
      backgroundColor: white,
      surfaceTintColor: primaryColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      contentPadding: const EdgeInsets.fromLTRB(30, 20, 0, 20),
      content: Row(
        children: [
          //circular loading
          const SizedBox(
            height: 30,
            width: 30,
            child: SpinKitFadingCircle(
              color: primaryColor,
              size: 22.0,
            ),
          ),

          //space
          const SizedBox(width: 20,),

          //loading text
          const Text(
            'Loading',
            style: TextStyle(
              color: primaryColor,
            ),
          ),

          //loading text
          AnimatedTextKit(
            isRepeatingAnimation: true,
            totalRepeatCount: 100,
            animatedTexts: [
              TyperAnimatedText(
                ".....",
                speed: const Duration(milliseconds: 500),
                textStyle: const TextStyle(
                  color: primaryColor,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}