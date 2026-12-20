import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

///brand name--------------------------
String brandName = "Match My Ride";

String brandMailAddress = "support@matchmyride.com";

String brandHelplineNumber = "1800-123-4567";

///version of application
const String version = "1.0.0";

///media query height and width
double queryHeight = 0;
double queryWidth = 0;

///primary color
const primaryColor = Color(0xff016b15); // Color(0xff2d9a49);

const color1 = Color(0xff016b15);
const color2 = Color(0xff00ca27);
const color3 = Color(0xff9bb870);
const color4 = Color(0xffc7e2bb);
const color5 = Color(0xfff3d5bd);
const color6 = Color(0xfff6e4cc);

///logo
const AssetImage logo = AssetImage('assets/images/logo.png');

///default user
const AssetImage defaultUser = AssetImage('assets/images/dp.png');

///loading color
const Color loadingColor = Color(0xffe0e0e0);

///canvas color
const canvasColor = Color.fromARGB(255, 217, 162, 118); // Color(0xff9cb770);

///accent canvas color
const accentCanvasColor = Color(0xFFf3f3f3);

///scaffold back ground color
const scaffoldBackgroundColor = Color(0xffe3e3e3);

///white color
const white = Colors.white;

///black color
const black = Colors.black;

///grey color
const grey = Color(0xff727272);

///red color
const red = Colors.red;

///horizontal space 10
const gap5 = SizedBox(
  height: 5,
);

///horizontal space 10
const gap10 = SizedBox(
  height: 10,
);

///horizontal space 15
const gap15 = SizedBox(
  height: 15,
);

///horizontal space 25
const gap25 = SizedBox(
  height: 25,
);

String readTimestamp(int timestamp) {
  DateTime datetime = DateTime.fromMillisecondsSinceEpoch(timestamp);
  String finalDate = DateFormat('dd/MM/yyyy').format(datetime);
  return finalDate;
}

String readDate(int timestamp) {
  DateTime datetime = DateTime.fromMillisecondsSinceEpoch(timestamp);
  String finalDate = DateFormat('dd/MM').format(datetime);
  return finalDate;
}

String readTimestampJoinedTime(int timestamp) {
  DateTime datetime = DateTime.fromMillisecondsSinceEpoch(timestamp);
  String finalDate = DateFormat.jm().format(datetime);
  return finalDate;
}

String readModernDate(int timestamp) {
  DateTime datetime = DateTime.fromMillisecondsSinceEpoch(timestamp);
  DateTime now = DateTime.now();
  if (datetime.year == now.year &&
      datetime.month == now.month &&
      datetime.day == now.day) {
    return "Today";
  }
  DateTime tomorrow = now.add(const Duration(days: 1));
  if (datetime.year == tomorrow.year &&
      datetime.month == tomorrow.month &&
      datetime.day == tomorrow.day) {
    return "Tomorrow";
  }
  return DateFormat('dd/MM/yyyy').format(datetime);
}

///capital first letter
String capitalFirstLetter(String word) {
  if (word.isEmpty) {
    return word;
  }
  return word[0].toUpperCase() + word.substring(1);
}

const String imageDP =
    "https://firebasestorage.googleapis.com/v0/b/matchmyride-c0f4c.appspot.com/o/dp.png?alt=media&token=dd079c46-bc09-442f-b9ea-3bb0157c2cf0";

String yourGoogleAPIKey = 'AIzaSyB3AJ346V-wawHGxPZaeG5ZMndcXeVLCEU';
