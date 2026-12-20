
import 'package:flutter/material.dart';
import 'package:matchmyride/screens/carpooling/cp%20inbox%20screen/chats_screen.dart';
import 'package:matchmyride/screens/carpooling/cp%20your%20rides/cp_your_rides.dart';

import 'package:remixicon/remixicon.dart';

import '../../../constant.dart';
import '../cp home screen/cp_home_screen.dart';
import '../cp publish screen/cp_publish_screen.dart';
import '../cp setting screen/cp_setting_screen.dart';








class CpNavigationScreen extends StatefulWidget {
  final int index;
  const CpNavigationScreen({super.key, this.index = 0});

  @override
  State<CpNavigationScreen> createState() => _CpNavigationScreenState();
}

class _CpNavigationScreenState extends State<CpNavigationScreen> {
  int currentIndex = 0;
  double iconSize = 21;
  Color activeIconColor = primaryColor;
  Color unActiveIconColor = grey;


  //navigation pages
  final navigationChange = const[
    CpHomeScreen(),
    CpPublishScreen(),
    CpYourRides(),
    ChatsScreen(),
    CpSettingScreen(),
  ];

  void onTap(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  void initState() {
    setState(() {
      currentIndex = widget.index;
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          splashColor: Colors.transparent,
          splashFactory: NoSplash.splashFactory,
          highlightColor: Colors.transparent,
          hoverColor: Colors.transparent,
        ),
        child: BottomNavigationBar(
          backgroundColor: white,
          type: BottomNavigationBarType.fixed,
          items: <BottomNavigationBarItem>[
            //home icon
            BottomNavigationBarItem(
              icon: Icon(
                Remix.home_line,
                color: unActiveIconColor,
                size: iconSize,
              ),
              activeIcon: Icon(
                Remix.home_fill,
                color: activeIconColor,
                size: iconSize,
              ),
              label: 'Home',
            ),

            //publish icon
            BottomNavigationBarItem(
              icon: Icon(
                Remix.add_circle_line,
                color: unActiveIconColor,
                size: iconSize,
              ),
              activeIcon: Icon(
                Remix.add_circle_fill,
                color: activeIconColor,
                size: iconSize,
              ),
              label: 'Publish',
            ),

            //your rides icon
            BottomNavigationBarItem(
              icon: Icon(
                Remix.taxi_wifi_line,
                color: unActiveIconColor,
                size: iconSize,
              ),
              activeIcon: Icon(
                Remix.taxi_wifi_fill,
                color: activeIconColor,
                size: iconSize,
              ),
              label: 'Your Rides',
            ),

            //inbox icon
            BottomNavigationBarItem(
              icon: Icon(
                Remix.chat_1_line,
                color: unActiveIconColor,
                size: iconSize,
              ),
              activeIcon: Icon(
                Remix.chat_1_fill,
                color: activeIconColor,
                size: iconSize,
              ),
              label: 'Inbox',
            ),

            //setting icon
            BottomNavigationBarItem(
              icon: Icon(
                Remix.settings_2_line,
                color: unActiveIconColor,
                size: iconSize,
              ),
              activeIcon: Icon(
                Remix.settings_2_fill,
                color: activeIconColor,
                size: iconSize,
              ),
              label: 'Setting',
            ),
          ],
          currentIndex: currentIndex,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          selectedItemColor: primaryColor,
          unselectedItemColor: grey,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          onTap: onTap,
        ),
      ),
      body: navigationChange.elementAt(currentIndex),
    );
  }
}