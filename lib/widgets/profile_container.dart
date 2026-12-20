import 'package:flutter/material.dart';

import '../constant.dart';




Widget profileContainer({
  required String name,
  required String imageUrl,
}){
  return Container(
    width: queryWidth,
    padding: const EdgeInsets.fromLTRB(30, 20, 30, 20),
    decoration: BoxDecoration(
      color: canvasColor,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Row(
      children: [
        //dp
        CircleAvatar(
          radius: 35,
          backgroundColor: grey,
          backgroundImage: defaultUser,
          foregroundImage: imageUrl.isNotEmpty ? NetworkImage(
            imageUrl
          ) : null,
        ),

        //space
        SizedBox(width: queryWidth*0.1,),

        //name
        SizedBox(
          width: 140,
          child: Text(
            name,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ),
      ],
    ),
  );
}