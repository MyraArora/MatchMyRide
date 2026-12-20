import 'package:flutter/material.dart';
import 'package:remixicon/remixicon.dart';

import '../constant.dart';




Widget rideStatusCard({
  required String fromTime,
  required String toTime,
  required String fromLocation,
  required String toLocation,
  required String riderImageUrl,
  required String riderName,
  required String status,
  required String date,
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //status
          Row(
            children: [
              Icon(
                status == "Approved" ? Remix.checkbox_circle_line : Remix.close_circle_line ,
                size: 22,
                color: status == "Approved" ? primaryColor : red,
              ),

              //space
              const SizedBox(width: 10,),

              //status
              Text(
                capitalFirstLetter(status),
                style: TextStyle(
                  color: status == "Approved" ? primaryColor : red,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          //space
          gap10,

          //date
          Text(
            date,
            style: const TextStyle(
              color: black,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),

          //space
          gap10,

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
                    width: 300,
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
                    width: 300,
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

          //divider
          const Divider(),

          //space
          gap5,

          Row(
            children: [
              //icon
              const Icon(
                Remix.car_fill,
                size: 22,
                color: black,
              ),

              //space
              const SizedBox(width: 10,),

              //dp
              CircleAvatar(
                radius: 18,
                backgroundColor: grey,
                backgroundImage: defaultUser,
                foregroundImage: riderImageUrl.isNotEmpty ? NetworkImage(riderImageUrl) : null,
              ),

              //space
              const SizedBox(width: 10),

              //name
              SizedBox(
                width: queryWidth*0.5,
                child: Text(
                  capitalFirstLetter(riderName),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    color: black,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}