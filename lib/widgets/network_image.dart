import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../constant.dart';

Widget networkImage({
  required String imageUrl,
  double height = 120,
  double width = 120,
  double borderRadius = 500,
}) {
  // Validate the imageUrl
  if (imageUrl.isEmpty || !Uri.tryParse(imageUrl)!.hasAbsolutePath == true) {
    return errorWidget(height, width);
  }
  return FittedBox(
    fit: BoxFit.scaleDown,
    child: CachedNetworkImage(
      height: height,
      width: width,
      fit: BoxFit.cover,
      imageUrl: imageUrl,
      imageBuilder: (context, imageProvider) => Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius),
          image: DecorationImage(
            image: imageProvider,
            fit: BoxFit.cover,
          ),
        ),
      ),
      placeholder: (context, url) => const Center(
        child: CircularProgressIndicator(
          backgroundColor: primaryColor,
          color: white,
        ),
      ),
      errorWidget: (context, url, error) => errorWidget(height, width),
    ),
  );
}

Widget errorWidget(double height, double width) {
  return Container(
    height: height,
    width: width,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(100),
      image: const DecorationImage(
        image: defaultUser,
      ),
    ),
  );
}
