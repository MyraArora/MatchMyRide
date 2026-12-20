import 'package:flutter/material.dart';
import 'package:remixicon/remixicon.dart';
import 'package:url_launcher/url_launcher.dart';
import '../constant.dart';

Widget carOwnerTile({
  required String name,
  required String carName,
  required String imageUrl,
  required String mobileNumber,
}){
  return Container(
    padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
    width: queryWidth,
    decoration: const BoxDecoration(
      color: white,
    ),
    child: Column(
      children: [
        //name and profile picture
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading:  CircleAvatar(
            radius: 25,
            backgroundColor: grey,
            backgroundImage: defaultUser,
            foregroundImage: NetworkImage(imageUrl),
          ),
          title: Text(
            capitalFirstLetter(name),
            maxLines: 1,
            style: const TextStyle(
              color: black,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          subtitle: Text(
            capitalFirstLetter(carName),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: black.withOpacity(0.6),
              fontSize: 14,
            ),
          ),
          trailing: IconButton(
            onPressed: (){
              launchUrl(Uri.parse('tel:+$mobileNumber'));
            },
            icon: const Icon(
              Remix.phone_fill,
              size: 22,
              color: primaryColor,
            ),
          ),
        ),
      ],
    ),
  );
}