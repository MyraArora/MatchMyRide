import 'package:flutter/material.dart';
import 'package:remixicon/remixicon.dart';
import '../constant.dart';

Widget rideStatusCardBus({
  required BuildContext context,
  required String fromTime,
  required String toTime,
  required String fromLocation,
  required String toLocation,
  required String busNumber,
  required String riderName,
  required double distance,
  VoidCallback? onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.all(15.0),
      margin:const EdgeInsets.only(bottom: 10),
      width: queryWidth,
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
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
                    color: Colors.black,
                  ),
                  Container(
                    width: 2,
                    height: 50,
                    color: Colors.black.withOpacity(0.6),
                  ),
                  const Icon(
                    Remix.circle_fill,
                    size: 16,
                    color: Colors.black,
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
                    width: 250,
                    child: Text(
                      fromLocation,
                      maxLines: 3,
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
                    width: 250,
                    child: Text(
                      toLocation,
                      maxLines: 3,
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
          const Divider(
            color: black,
          ),

          //space
          gap5,

          Row(
            children: [
              //icon
              const Icon(
                Remix.bus_fill,
                size: 22,
                color: black,
              ),

              //space
              const SizedBox(width: 10),

              //name
              Text(
                "$busNumber (${capitalFirstLetter(riderName)})",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 16,
                  color: black,
                ),
              ),
            ],
          ),
          gap10,
          Row(
            children: [
              //icon
              const Icon(
                Icons.location_on_outlined,
                size: 22,
                color: black,
              ),

              //space
              const SizedBox(width: 10),

              //name
              SizedBox(
                width: 250,
                child: Text(
                  "This van's route is ${(distance/1000).toStringAsFixed(2)} km away from your location.",
                  maxLines: 5,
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
