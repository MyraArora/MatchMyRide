import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:matchmyride/models/notification_model.dart';
import 'package:matchmyride/widgets/shared_preferance.dart';

class NotificationProvider with ChangeNotifier {
  final firestore = FirebaseFirestore.instance;
  List<NotificationModel> notificationModel = [];
  bool valueNoti = false;
  mGetNotification() async {
    List<NotificationModel> notificationModel = [];
    await firestore
        .collection("notification")
        .orderBy("timestamp", descending: true)
        .get()
        .then(
          (value) => value.docs.forEach(
            (element) => notificationModel.add(
              NotificationModel.fromJson(element.data()),
            ),
          ),
        );
    this.notificationModel = notificationModel;
    valueNoti = true;
    notifyListeners();
  }

  List<NotificationModel> mGetNotificationRead() {
    List<NotificationModel> model = [];
    String? number = Shared.pref.getString("number");
    for (var i = 0; i < notificationModel.length; i++) {
      if (notificationModel[i].read!.any((element) => element == number)) {
        model.add(notificationModel[i]);
      }
    }
    return model;
  }

  List<NotificationModel> mGetNotificationUnRead() {
    List<NotificationModel> model = [];
    String? number = Shared.pref.getString("number");
    for (var i = 0; i < notificationModel.length; i++) {
      if (!notificationModel[i].read!.any((element) => element == number)) {
        model.add(notificationModel[i]);
      }
    }
    return model;
  }

  mUpdateNotifcaition({required String id})async{
    String number1 = Shared.pref.getString("number")!;
     List<dynamic> favourite = [number1];
    await firestore
        .collection("notification")
        .doc(id)
        .update({'read': FieldValue.arrayUnion(favourite)});
    notifyListeners();
  }
}
