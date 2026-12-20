import 'package:flutter/material.dart';
import 'package:remixicon/remixicon.dart';

import '../constant.dart';





Widget rideLocationDetailsWidget({
  required String fromTime,
  required String toTime,
  required String fromAddress,
  required String toAddress,
}){
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Status line with icons
      Column(
        children: [
          const Icon(
            Remix.circle_line,
            size: 16,
            color: Colors.green,
          ),

          Container(
            width: 2,
            height: 50,
            color: Colors.grey,
          ),

          const Icon(
            Remix.circle_fill,
            size: 16,
            color: Colors.green,
          ),
        ],
      ),

      //space
      const SizedBox(width: 10),

      // Time, Location, and Travel Info
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //from time
          Text(
            fromTime,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: black,
            ),
          ),

          //space
          const SizedBox(height: 5),

          //from location
          SizedBox(
            width: queryWidth*0.8,
            child: Text(
              fromAddress,
              overflow: TextOverflow.ellipsis,
              maxLines: 4,
              style: const TextStyle(
                fontSize: 14,
                color: black,
              ),
            ),
          ),

          //space
          const SizedBox(height: 10),

          //to time
          Text(
            toTime,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: black,
            ),
          ),

          //space
          const SizedBox(height: 5),

          //to location
          SizedBox(
            width: queryWidth*0.8,
            child: Text(
              toAddress,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
                color: black,
              ),
            ),
          ),
        ],
      ),
    ],
  );
}