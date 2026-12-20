import 'package:flutter/material.dart';
import 'package:remixicon/remixicon.dart';

import '../constant.dart';




Widget rideCard({
  required String fromTime,
  required String toTime,
  required String fromLocation,
  required String toLocation,
  required String riderImageUrl,
  required String riderName,
  // required String rating,
  required double amount,
  required String capacity,
  VoidCallback? onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.all(15.0),
      margin: const EdgeInsets.only(bottom: 15),
      width: queryWidth,
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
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
                        width: 100,
                        child: Text(
                          fromLocation,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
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
                        width: 100,
                        child: Text(
                          toLocation,
                          maxLines: 1,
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
              ),

              // Driver info and ride details
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      //dp
                      CircleAvatar(
                        radius: 20,
                        backgroundColor: grey,
                        backgroundImage: defaultUser,
                        foregroundImage: riderImageUrl.isNotEmpty ? NetworkImage(riderImageUrl) : null,
                      ),

                      //space
                      const SizedBox(width: 10),

                      //name and rating
                      SizedBox(
                        width: 100,
                        child: Text(
                          capitalFirstLetter(riderName),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: black,
                          ),
                        ),
                      ),
                    ],
                  ),

                  //space
                  const SizedBox(height: 10),

                  //amount
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      "\u20b9 ${amount.toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: primaryColor,
                      ),
                    ),
                  ),

                  //space
                  const SizedBox(height: 5),

                  //seats available
                  Row(
                    children: [
                      //walk icon
                      const Icon(Icons.directions_walk, size: 16, color: black,),

                      //space
                      const SizedBox(width: 5),

                      //seats
                      Text(
                        "$capacity seats", // available seats
                        style: const TextStyle(
                          fontSize: 14,
                          color: black,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ),
  );
}