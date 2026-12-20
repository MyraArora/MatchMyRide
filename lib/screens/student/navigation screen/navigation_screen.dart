import 'package:flutter/material.dart';
import 'package:matchmyride/screens/student/home%20screen/tabs/routes%20tab/route_screen.dart';
import 'package:remixicon/remixicon.dart';
import '../../../constant.dart';
import '../notifications screen/notifications_screen.dart';
import '../setting screen/setting_screen.dart';

class NavigationScreen extends StatefulWidget {
  final int index;
  const NavigationScreen({super.key, this.index = 0});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  int currentIndex = 0;
  double iconSize = 21;
  Color activeIconColor = primaryColor;
  Color unActiveIconColor = grey;


  //navigation pages
  final navigationChange = const[
    // HomeScreen(),
    BusRouteScreen(),
    NotificationsScreen(),
    // DonateScreen(),
    SettingsScreen(),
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
            // BottomNavigationBarItem(
            //   icon: Icon(
            //     Remix.home_line,
            //     color: unActiveIconColor,
            //     size: iconSize,
            //   ),
            //   activeIcon: Icon(
            //     Remix.home_fill,
            //     color: activeIconColor,
            //     size: iconSize,
            //   ),
            //   label: 'Home',
            // ),
            //Bus icon
            BottomNavigationBarItem(
              icon: Icon(
                Remix.bus_line,
                color: unActiveIconColor,
                size: iconSize,
              ),
              activeIcon: Icon(
                Remix.bus_fill,
                color: activeIconColor,
                size: iconSize,
              ),
              label: 'Your Vans',
            ),

            //notifications icon
            BottomNavigationBarItem(
              icon: Icon(
                Remix.notification_4_line,
                color: unActiveIconColor,
                size: iconSize,
              ),
              activeIcon: Icon(
                Remix.notification_4_fill,
                color: activeIconColor,
                size: iconSize,
              ),
              label: 'Notifications',
            ),

            //reels icon
            // BottomNavigationBarItem(
            //   icon: Icon(
            //     Remix.hand_heart_line,
            //     color: unActiveIconColor,
            //     size: iconSize,
            //   ),
            //   activeIcon: Icon(
            //     Remix.hand_heart_fill,
            //     color: activeIconColor,
            //     size: iconSize,
            //   ),
            //   label: 'Donate',
            // ),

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
