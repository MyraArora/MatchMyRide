import 'package:flutter/material.dart';

import '../constant.dart';


Widget categoryTile({
  VoidCallback? onTap,
  required String title,
}){
  return ListTile(
    dense: true,
    onTap: onTap,
    title: Text(
      title,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(
        color: black,
        fontSize: 16,
      ),
    ),
  );
}