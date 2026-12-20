import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:matchmyride/main.dart';
import 'package:matchmyride/models/publish_model.dart';
import 'package:matchmyride/models/user_model.dart';
import 'package:matchmyride/providers/validation_provider.dart';
import 'package:matchmyride/widgets/shared_preferance.dart';
import 'package:provider/provider.dart';

class RideProvider with ChangeNotifier {
  final firestore = FirebaseFirestore.instance;
  GeoPoint? geoPointPickOff;
  mUpdateGeopointForPic({required GeoPoint geoPointPickOff}) {
    this.geoPointPickOff = geoPointPickOff;
    notifyListeners();
  }

  GeoPoint? geoPointDropOff;
  mUpdateGeopointForDrop({required GeoPoint geoPointDropOff}) {
    this.geoPointDropOff = geoPointDropOff;
    notifyListeners();
  }

  mPostMyRide({
    required String pickFrom,
    required String dropOff,
    required String chooseTime,
    required String leftTime,
    required String convenceName,
    required String description,
    required int amount,
    required String date,
    required int totalPerson,
  }) async {
    ValidationProvider value = Provider.of<ValidationProvider>(
        navigatorKey.currentContext!,
        listen: false);
    DocumentReference reference = firestore.collection("myride").doc();
    String id = reference.id;

    String pickCity = "";
    String dropCity = "";
    if (geoPointPickOff != null && geoPointDropOff != null) {
      //Pick Off
      List<Placemark> placemarks = await placemarkFromCoordinates(
          geoPointPickOff!.latitude, geoPointPickOff!.longitude);
      if (placemarks.isNotEmpty) {
        Placemark placemark = placemarks[0];
        pickCity = '${placemark.administrativeArea}';
      }

      //Drop Off
      List<Placemark> placemarksDrop = await placemarkFromCoordinates(
          geoPointDropOff!.latitude, geoPointDropOff!.longitude);
      if (placemarksDrop.isNotEmpty) {
        Placemark placemark = placemarksDrop[0];
        dropCity = '${placemark.administrativeArea}';
      }
    }

    int selectDate = 0;
    if (date == "Today") {
      selectDate = DateTime.parse(DateTime.now().toString().split(" ")[0])
          .millisecondsSinceEpoch;
    } else if (date == "Tomorrow") {
      selectDate = DateTime.parse(DateTime.now()
              .add(const Duration(days: 1))
              .toString()
              .split(" ")[0])
          .millisecondsSinceEpoch;
    } else {
      selectDate = DateTime.parse(date).millisecondsSinceEpoch;
    }
    PublishModel model = PublishModel(
      number: value.userModel!.number,
      name: value.userModel!.name,
      profile: value.userModel!.profile,
      gender: value.userModel!.gender,
      pickFrom: pickFrom,
      dropOff: dropOff,
      chooseTime: chooseTime,
      leftTime: leftTime,
      status: "Pending",
      convenceName: convenceName,
      requestPerson: "",
      amount: amount * totalPerson,
      description: description,
      id: id,
      date: selectDate,
      totalPerson: totalPerson,
      timestamp: DateTime.now().millisecondsSinceEpoch,
      geoPointPickOff: geoPointPickOff,
      geoPointDropOff: geoPointDropOff,
      pickCity: pickCity,
      dropCity: dropCity,
    );
    await firestore.collection("myride").doc(id).set(model.toMap());
    notifyListeners();
  }

  List<PublishModel> myPublishModel = [];
  bool valueMyPublish = false;
  mGetMyPublish() async {
    List<PublishModel> myPublishModel = [];
    String? number = Shared.pref.getString("number");
    await firestore
        .collection("myride")
        .where("number", isEqualTo: number)
        .orderBy("timestamp", descending: true)
        .get()
        .then(
          (value) => value.docs.forEach(
            (element) => myPublishModel.add(
              PublishModel.fromJson(element.data()),
            ),
          ),
        );
    this.myPublishModel = myPublishModel;
    valueMyPublish = true;
    notifyListeners();
  }

  List<PublishModel> myRideModel = [];
  bool valueMyRide = false;
  mGetMyRide({required int totalPerson, required int date}) async {
    List<PublishModel> myRideModel = [];
    ValidationProvider value = Provider.of<ValidationProvider>(
        navigatorKey.currentContext!,
        listen: false);
    String pickCity = "";
    String dropCity = "";
    if (geoPointPickOff != null && geoPointDropOff != null) {
      //Pick Off
      List<Placemark> placemarks = await placemarkFromCoordinates(
          geoPointPickOff!.latitude, geoPointPickOff!.longitude);
      if (placemarks.isNotEmpty) {
        Placemark placemark = placemarks[0];
        pickCity = '${placemark.administrativeArea}';
      }

      //Drop Off
      List<Placemark> placemarksDrop = await placemarkFromCoordinates(
          geoPointDropOff!.latitude, geoPointDropOff!.longitude);
      if (placemarksDrop.isNotEmpty) {
        Placemark placemark = placemarksDrop[0];
        dropCity = '${placemark.administrativeArea}';
      }
    } else {
      pickCity = value.userModel!.city!;
      dropCity = value.userModel!.city!;
    }
    await firestore
        .collection("myride")
        .where("pickCity", isEqualTo: pickCity)
        .where("dropCity", isEqualTo: dropCity)
        .where("gender",
            isEqualTo: value.userModel!.gender == "Male" ? "Male" : "Female")
        // .where("totalPerson", isEqualTo: totalPerson)
        .where("date", isGreaterThan: date)
        .get()
        .then(
          (value) => value.docs.forEach(
            (element) => myRideModel.add(
              PublishModel.fromJson(element.data()),
            ),
          ),
        );
    this.myRideModel = myRideModel;
    valueMyRide = true;
    notifyListeners();
  }

  mClearMyRideValue() {
    valueMyRide = false;
    notifyListeners();
  }

  mUpdateRide({required String id}) async {
    String? number = Shared.pref.getString("number");
    await firestore
        .collection("myride")
        .doc(id)
        .update({"requestPerson": number, "status": "Awaiting"});
    notifyListeners();
  }

  List<PublishModel> myBookRideModel = [];
  bool valueMyBookRide = false;
  mGetMyBookRide() async {
    List<PublishModel> myBookRideModel = [];
    String? number = Shared.pref.getString("number");
    await firestore
        .collection("myride")
        .where("requestPerson", isEqualTo: number)
        .orderBy("timestamp", descending: true)
        .get()
        .then(
          (value) => value.docs.forEach(
            (element) => myBookRideModel.add(
              PublishModel.fromJson(element.data()),
            ),
          ),
        );
    this.myBookRideModel = myBookRideModel;
    valueMyBookRide = true;
    notifyListeners();
  }

  UserModel? userProfile;
  mGetUserProfile({required String number}) async {
    UserModel? userProfile;
    await firestore
        .collection("users")
        .doc(number)
        .get()
        .then((value) => userProfile = UserModel.fromJson(value.data()!));
    this.userProfile = userProfile;
    notifyListeners();
  }

  mRejectedRide({required String id}) async {
    await firestore
        .collection("myride")
        .doc(id)
        .update({"requestPerson": "", "status": "Pending"});
    await mGetMyPublish();
    notifyListeners();
  }

  mApprovedRide({required String id}) async {
    await firestore.collection("myride").doc(id).update({"status": "Approved"});
    await mGetMyPublish();
    notifyListeners();
  }
}
