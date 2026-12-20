import 'package:flutter/material.dart';
import 'package:matchmyride/constant.dart';
import 'package:matchmyride/providers/notification_provider.dart';
import 'package:provider/provider.dart';
import 'package:remixicon/remixicon.dart';

import '../../../../../widgets/no_data_found_widget.dart';
import '../../notification details screen/notifications_details_screen.dart';

class UnreadNotifications extends StatelessWidget {
  const UnreadNotifications({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<NotificationProvider>(
      builder: (context, value, child) => Scrollbar(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(10, 15, 10, 15),
          child: value.valueNoti == false
              ? const Center(
                  child:
                      SizedBox(height: 40, child: CircularProgressIndicator()))
              : value.valueNoti == true &&
                      value.mGetNotificationUnRead().isEmpty
                  ? Center(child: noDataFoundWidget(context: context))
                  : Column(
                      children: List.generate(
                          value.mGetNotificationUnRead().length, (index) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          decoration: BoxDecoration(
                            color: white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: ListTile(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      NotificationsDetailsScreen(
                                    model:
                                        value.mGetNotificationUnRead()[index],
                                  ),
                                ),
                              );
                            },
                            splashColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            leading: const CircleAvatar(
                              backgroundColor: primaryColor,
                              child: Icon(
                                Remix.notification_4_line,
                                size: 22,
                                color: white,
                              ),
                            ),
                            title: Text(
                              "${value.mGetNotificationUnRead()[index].title}",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: black,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              "${value.mGetNotificationUnRead()[index].subTitle}",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: black,
                                fontSize: 14,
                              ),
                            ),
                            trailing: const Icon(
                              Remix.arrow_right_s_line,
                              size: 22,
                              color: black,
                            ),
                          ),
                        );
                      }),
                    ),
        ),
      ),
    );
  }
}
