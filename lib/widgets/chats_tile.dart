import 'package:flutter/material.dart';
import 'package:remixicon/remixicon.dart';

import '../constant.dart';




Widget chatsTile({
  dynamic backgroundImage = defaultUser,
  required String title,
  required String subTitle,
  required String time,
  required int notificationNumber,
  VoidCallback? onTap,
}){
  return Column(
    children: [
      ListTile(
        contentPadding: EdgeInsets.zero,
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: grey,
          backgroundImage: backgroundImage,
          radius: 18,
        ),
      
        title: Text(
          title,
          style: const TextStyle(
            color: black,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      
        subtitle: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            //send status
            const Icon(
              Remix.check_double_line,
              color: grey,
              size: 15,
            ),
      
            //last chat
            Text(
              subTitle,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: grey,
                fontSize: 13,
              ),
            ),
          ],
        ),
      
        trailing: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //time of delivery
            Text(
              time,
              style: const TextStyle(
                color: grey,
                fontSize: 13,
              ),
            ),
      
            //space
            const SizedBox(height: 5,),
      
            //badge
         notificationNumber==0?const SizedBox():   Container(
              padding: const EdgeInsets.fromLTRB(5, 1, 5, 1),
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.circular(100),
              ),
              child: Text(
                '$notificationNumber',
                style: const TextStyle(
                  color: black,
                  fontSize: 10,
                ),
              ),
            ),
          ],
        ),
      ),
    const  Divider(),
    ],
  );
}