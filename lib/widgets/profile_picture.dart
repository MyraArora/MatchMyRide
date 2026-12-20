import 'package:flutter/material.dart';
import 'package:remixicon/remixicon.dart';

import '../constant.dart';




Widget profilePicture({
  VoidCallback? onTapDp,
  VoidCallback? onTapCamera,
  String imageUrl = "",
}){
  return Stack(
    clipBehavior: Clip.none,
    alignment: Alignment.bottomRight,
    children: [
      //dp
      GestureDetector(
        onTap: onTapDp,
        child: Hero(
          tag: 'profileDp',
          child: CircleAvatar(
            radius: 50,
            backgroundColor: grey,
            backgroundImage: defaultUser,
            foregroundImage: imageUrl.isNotEmpty
                ? NetworkImage(
              imageUrl,
            ) : null,
          ),
        ),
      ),

      //camera icon
      GestureDetector(
        onTap: onTapCamera,
        child: const CircleAvatar(
          backgroundColor: scaffoldBackgroundColor,
          radius: 13.5,
          child: Icon(
            Remix.camera_fill,
            size: 14.2,
            color: primaryColor,
          ),
        ),
      ),
    ],
  );
}