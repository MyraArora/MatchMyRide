import 'package:flutter/material.dart';
import 'package:remixicon/remixicon.dart';

import '../constant.dart';




Widget selectorTextField({
  required IconData prefixIcon,
  required String label,
  VoidCallback? onTap,
}){
  return GestureDetector(
    onTap: onTap,
    child: Container(
      height: 48,
      padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
      width: queryWidth,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: black,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          //prefix icon and label
          SizedBox(
            //color: red,
            width: queryWidth*0.6,
            child: Row(
              children: [
                ///prefix icon
                Icon(
                  prefixIcon,
                  size: 20,
                  color: black,
                ),

                //space
                const SizedBox(width: 15,),

                ///label
                Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: const TextStyle(
                    color: black,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),

          //trailing
          const Icon(
            Remix.arrow_down_s_line,
            size: 20,
            color: black,
          ),
        ],
      ),
    ),
  );
}
