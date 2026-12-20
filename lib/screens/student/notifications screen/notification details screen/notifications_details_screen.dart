import 'package:flutter/material.dart';
import 'package:matchmyride/models/notification_model.dart';
import 'package:matchmyride/providers/notification_provider.dart';
import 'package:provider/provider.dart';
import '../../../../constant.dart';
import '../../../../widgets/common_app_bar.dart';

class NotificationsDetailsScreen extends StatefulWidget {
  final NotificationModel model;
  const NotificationsDetailsScreen({
    super.key,
    required this.model,
  });

  @override
  State<NotificationsDetailsScreen> createState() =>
      _NotificationsDetailsScreenState();
}

class _NotificationsDetailsScreenState
    extends State<NotificationsDetailsScreen> {
  final ScrollController scrollController = ScrollController();
  @override
  void initState() {
    super.initState();
    Provider.of<NotificationProvider>(context, listen: false)
        .mUpdateNotifcaition(id: widget.model.id!);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar(
        title: "Notifications",
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width,
                child: Scrollbar(
                  controller: scrollController,
                  child: SingleChildScrollView(
                    controller: scrollController,
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        //title
                        SelectionArea(
                          child: Text(
                            widget.model.title!,
                            style: const TextStyle(
                              color: black,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        //space
                        gap5,

                        //date and time
                        SelectionArea(
                          child: Text(
                            readTimestamp(widget.model.timestamp!),
                            style: TextStyle(
                              color: black.withOpacity(0.6),
                              fontSize: 12,
                            ),
                          ),
                        ),

                        //space
                        gap25,

                        //date and time
                        SelectionArea(
                          child: Text(
                            widget.model.subTitle!,
                            style: const TextStyle(
                              color: black,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
