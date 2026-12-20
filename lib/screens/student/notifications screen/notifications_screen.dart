import 'package:flutter/material.dart';
import 'package:matchmyride/providers/notification_provider.dart';
import 'package:provider/provider.dart';

import '../../../constant.dart';
import '../navigation screen/navigation_screen.dart';
import 'tabs/read notifications/read_notifications.dart';
import 'tabs/unread notifications/unread_notifications.dart';




class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {


  @override
  void initState() {
    super.initState();
    Provider.of<NotificationProvider>(context,listen: false).mGetNotification();
  }
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, Object? result){
        if (didPop) {
          return;
        }
        if (context.mounted) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context)=> const NavigationScreen(),
            ),
                (route)=> false,
          );
        }
      },
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            centerTitle: true,
            title: const Text("Notifications"),
          ),
          body: SafeArea(
            child: Column(
              children: [
                ///tab bar
                TabBar(
                  physics: const NeverScrollableScrollPhysics(),
                  indicatorSize: TabBarIndicatorSize.tab,
                  indicatorColor: primaryColor,
                  labelColor: primaryColor,
                  unselectedLabelColor: black.withOpacity(0.3),
                  dividerHeight: 1,
                  splashFactory: NoSplash.splashFactory,
                  tabs: const [
                    Tab(
                      text: 'Unread',
                    ),
                    Tab(
                      text: 'Read',
                    ),
                  ],
                ),

                ///tab bar view
                const Expanded(
                  child: TabBarView(
                    children: [
                      ///content in unread tab
                      UnreadNotifications(),

                      ///content in read tab
                      ReadNotifications(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
