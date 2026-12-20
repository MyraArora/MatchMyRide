import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:matchmyride/constant.dart';
import 'package:matchmyride/main.dart';
import 'package:matchmyride/models/bus_routes_model.dart';
import 'package:matchmyride/models/school_model.dart';
import 'package:matchmyride/models/user_model.dart';
import 'package:matchmyride/screens/auth%20screen/sign%20in%20screen/otp%20screen/otp_screen.dart';
import 'package:matchmyride/screens/auth%20screen/signup%20screen/signup_screen.dart';
import 'package:matchmyride/screens/carpooling/cp%20navigation%20screen/cp_navigation_screen.dart';
import 'package:matchmyride/widgets/shared_preferance.dart';
import '../screens/student/navigation screen/navigation_screen.dart';
import 'dart:typed_data';
import 'package:flutter/services.dart' show rootBundle;
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'dart:ui' as ui;
import '../widgets/ride_status_card_bus.dart';

class ValidationProvider with ChangeNotifier {
  final firestore = FirebaseFirestore.instance;
  FirebaseAuth firebaseAuth = FirebaseAuth.instance;
  String? verficationIdFirebase;

  sentOTP(
    String num,
  ) async {
    try {
      await firebaseAuth.verifyPhoneNumber(
        phoneNumber: "+91$num",
        verificationCompleted: (credential) async {
          await firebaseAuth.signInWithCredential(credential);
        },
        verificationFailed: (FirebaseAuthException e) {
          const snackBar = SnackBar(
            content: Text(
              'OTP Sent Unsuccessfull! Please Check Your Number',
              style: TextStyle(
                fontSize: 12,
              ),
            ),
            backgroundColor: Colors.red,
          );
          ScaffoldMessenger.of(navigatorKey.currentContext!)
              .showSnackBar(snackBar);
          Navigator.pop(navigatorKey.currentContext!);
          notifyListeners();
        },
        codeSent: (verificationId, resendToken) {
          verficationIdFirebase = verificationId;
          const snackBar = SnackBar(
            content: Text(
              'OTP Send!',
              style: TextStyle(
                fontSize: 12,
              ),
            ),
            backgroundColor: Colors.green,
          );
          ScaffoldMessenger.of(navigatorKey.currentContext!)
              .showSnackBar(snackBar);
          Navigator.pop(navigatorKey.currentContext!);
          Navigator.push(
            navigatorKey.currentContext!,
            MaterialPageRoute(
              builder: (context) => OtpScreen(
                mobileNumber: num,
              ),
            ),
          );
          notifyListeners();
        },
        codeAutoRetrievalTimeout: (verificationId) {},
        timeout: const Duration(seconds: 120),
      );
      notifyListeners();
    } catch (e) {
      print(e);
    }
  }

  resendOTP(
    String num,
  ) async {
    await FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: "+91$num",
      verificationCompleted: (credential) {},
      verificationFailed: (FirebaseAuthException e) {
        notifyListeners();
      },
      codeSent: (verificationId, resendToken) {
        verficationIdFirebase = verificationId;
        const snackBar = SnackBar(
          content: Text(
            'OTP Send!',
            style: TextStyle(
              fontSize: 12,
            ),
          ),
          backgroundColor: Colors.green,
        );
        ScaffoldMessenger.of(navigatorKey.currentContext!)
            .showSnackBar(snackBar);
        notifyListeners();
      },
      codeAutoRetrievalTimeout: (verificationId) {},
      timeout: const Duration(seconds: 120),
    );
    notifyListeners();
  }

  verifyOTP(String code, String number) async {
    PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: verficationIdFirebase!, smsCode: code);
    try {
      UserCredential userCredential =
          await FirebaseAuth.instance.signInWithCredential(credential);
      if (userCredential.user != null) {
        await mCheckUser(
          number: "91$number",
        );
        if (checkUserModel == null) {
          Navigator.pop(navigatorKey.currentContext!);
          Navigator.pushAndRemoveUntil(
              navigatorKey.currentContext!,
              MaterialPageRoute(
                builder: (context) => SignUpScreen(
                  mobileNumber: "91$number",
                ),
              ),
              (route) => false);
        } else {
          await mGetUser(number: "91$number");
          Navigator.pop(navigatorKey.currentContext!);
          if (userModel!.role == 0) {
            Shared.pref.setString("number", "91$number");
            Navigator.pushAndRemoveUntil(
              navigatorKey.currentContext!,
              MaterialPageRoute(
                builder: (context) => const NavigationScreen(),
              ),
              (route) => false,
            );
          } else {
            // if (userModel!.status == true) {
            Shared.pref.setString("number", "91$number");
            Navigator.pushReplacement(
              navigatorKey.currentContext!,
              MaterialPageRoute(
                  builder: (context) => const CpNavigationScreen(
                        index: 0,
                      )),
            );
          }
        }
        notifyListeners();
      } else {
        Navigator.pop(navigatorKey.currentContext!);
        const snackBar = SnackBar(
          content: Text(
            'Invalid OTP!',
            style: TextStyle(
              fontSize: 12,
            ),
          ),
          backgroundColor: Colors.red,
        );
        ScaffoldMessenger.of(navigatorKey.currentContext!)
            .showSnackBar(snackBar);
      }
    } on FirebaseAuthException catch (ex) {
      print(ex);
      Navigator.pop(navigatorKey.currentContext!);
      SnackBar snackBar = SnackBar(
        content: Text(
          "${ex.message}",
          style: const TextStyle(
            fontSize: 12,
          ),
        ),
        backgroundColor: Colors.red,
      );
      ScaffoldMessenger.of(navigatorKey.currentContext!).showSnackBar(snackBar);
      notifyListeners();
    }
  }

  UserModel? checkUserModel;
  mCheckUser({required String number}) async {
    UserModel? checkUserModel;
    await firestore.collection("users").doc(number).get().then((value) =>
        checkUserModel =
            value.data() == null ? null : UserModel.fromJson(value.data()!));
    this.checkUserModel = checkUserModel;
    notifyListeners();
  }

  TextEditingController nameController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController dateOfBirthController = TextEditingController();
  String selectedState = "Select State";
  String selectedGender = "Select Gender";
  String selectedRole = "Select Role";
  String selectedCity = "Select City";
  String selectedRecurring = "";
  String schoolName = "";
  UserModel? userModel;
  mGetUser({required String number}) async {
    // String? number = Shared.pref.getString("number");
    UserModel? userModel;
    await firestore.collection("users").doc(number).get().then((value) =>
        userModel =
            value.data() == null ? null : UserModel.fromJson(value.data()!));
    this.userModel = userModel;
    if (userModel != null) {
      nameController = TextEditingController(text: userModel!.name);
      mobileController = TextEditingController(text: userModel!.number);
      dateOfBirthController =
          TextEditingController(text: userModel!.dateOfBirth);
      selectedState = userModel!.state!;
      selectedGender = userModel!.gender!;
      selectedRole = userModel!.role == 0 ? "Student" : "Carpooling";
      selectedCity = userModel!.city!;
      selectedRecurring = userModel!.recurring!;
      schoolName = userModel!.schoolName!;
    }
    notifyListeners();
  }

  mGetUserStream() async {
    String? number = Shared.pref.getString("number");
    DocumentReference<Map<String, dynamic>> collectionReference =
        FirebaseFirestore.instance.collection('users').doc(number);
    Stream<DocumentSnapshot<Map<String, dynamic>>> stream =
        collectionReference.snapshots();
    stream.listen((DocumentSnapshot<Map<String, dynamic>> snapshot) {
      UserModel? userModel;
      userModel = UserModel.fromJson(snapshot.data()!);
      this.userModel = userModel;

      nameController = TextEditingController(text: userModel.name);
      mobileController = TextEditingController(text: userModel.number);
      dateOfBirthController =
          TextEditingController(text: userModel.dateOfBirth);
      selectedState = userModel.state!;
      selectedGender = userModel.gender!;
      selectedRole = userModel.role == 0 ? "Student" : "Carpooling";
      selectedCity = userModel.city!;

      notifyListeners();
    });
    notifyListeners();
  }

  String? profileName;
  dynamic profileBytes;
  mUpdateProfile({required String profileName, required dynamic profileBytes}) {
    this.profileName = profileName;
    this.profileBytes = profileBytes;
    notifyListeners();
  }

  String? documentFrontName;
  dynamic documentFrontBytes;
  mUpdateDocumentFront(
      {required String documentFrontName,
      required dynamic documentFrontBytes}) {
    this.documentFrontName = documentFrontName;
    this.documentFrontBytes = documentFrontBytes;
    notifyListeners();
  }

  mRemoveDocumentFront() {
    documentFrontBytes = null;
    documentFrontName = null;
    notifyListeners();
  }

  String? documentBackName;
  dynamic documentBackBytes;
  mUpdateDocumentBack(
      {required String documentBackName, required dynamic documentBackBytes}) {
    this.documentBackName = documentBackName;
    this.documentBackBytes = documentBackBytes;
    notifyListeners();
  }

  mRemoveDocumentBack() {
    documentBackBytes = null;
    documentBackName = null;
    notifyListeners();
  }

  mCreateUser({
    required String name,
    required String dob,
    required String gender,
    required int role,
    required String number,
    required String state,
    required String city,
    required String schoolName,
    required String recurring,
  }) async {
    DocumentReference reference = firestore.collection("users").doc();
    String id = reference.id;

    //////////Profile/////////////
    String url;
    if (profileBytes != null) {
      final uploadingImage = await FirebaseStorage.instance
          .ref("Profile Images/$id$profileName")
          .putData(profileBytes)
          .onError((error, stackTrace) {
        throw error!;
      });
      url = await uploadingImage.ref.getDownloadURL();
    } else {
      url = imageDP;
    }

    String schoolId = "";
    if (schoolName != "") {
      int index =
          schoolModel.indexWhere((element) => element.name == schoolName);
      schoolId = schoolModel[index].id!;
    } else {
      schoolId = "";
    }
    UserModel model = UserModel(
      number: number,
      name: name,
      dateOfBirth: dob,
      gender: gender,
      profile: url,
      state: state,
      city: city,
      status: "Approved",
      documentFront: "",
      documentBack: "",
      geoPoint: null,
      block: false,
      role: role,
      timestamp: DateTime.now().millisecondsSinceEpoch,
      schoolId: schoolId,
      schoolName: schoolName,
      recurring: recurring,
    );
    await firestore.collection("users").doc(number).set(model.toMap());
    notifyListeners();
  }

  GeoPoint? geoPoint;
  mUpdateCureentPostion({required GeoPoint geoPoint}) {
    this.geoPoint = geoPoint;
    notifyListeners();
  }

  String? currentLocation;
  findAddressFromGeoPoints(double latitude, double longitude) async {
    String? currentLocation;
    try {
      List<Placemark> placemarks =
          await placemarkFromCoordinates(latitude, longitude);
      if (placemarks.isNotEmpty) {
        Placemark placemark = placemarks[0];
        String address =
            '${placemark.street}, ${placemark.locality}, ${placemark.administrativeArea}, ${placemark.country}, ${placemark.postalCode}';
        // String address =
        //     '${placemark.street}, ${placemark.locality}, ${placemark.administrativeArea}, ${placemark.country}, ${placemark.postalCode}';
        currentLocation = address;
        print(address);
      } else {
        currentLocation = "No Location Get";
      }
    } catch (e) {
      print(e);
      currentLocation = "No Location Get";
    }
    this.currentLocation = currentLocation;
    notifyListeners();
  }

  mUpdateProfileInfo({
    required String name,
    required String dob,
    required String gender,
    required String state,
    required String city,
    required int role,
    required String recurring,
    required String schoolName,
  }) async {
    DocumentReference reference = firestore.collection("users").doc();
    String id = reference.id;
    String url;
    if (profileBytes != null) {
      final uploadingImage = await FirebaseStorage.instance
          .ref("Profile Images/$id.png")
          .putData(profileBytes)
          .onError((error, stackTrace) {
        throw error!;
      });
      url = await uploadingImage.ref.getDownloadURL();
    } else {
      url = userModel!.profile!;
    }

    String schoolId = "";
    if (schoolName != "") {
      int index =
          schoolModel.indexWhere((element) => element.name == schoolName);
      schoolId = schoolModel[index].id!;
    } else {
      schoolId = "";
    }

    UserModel model = UserModel(
      name: name,
      state: state,
      dateOfBirth: dob,
      city: city,
      profile: url,
      gender: gender,
      role: role,
      schoolId: schoolId,
      schoolName: schoolName,
      recurring: recurring,
    );
    await firestore
        .collection("users")
        .doc(userModel!.number)
        .update(model.toUpdateMap());
    notifyListeners();
  }

  List<SchoolModel> schoolModel = [];
  mGetSchool() async {
    List<SchoolModel> schoolModel = [];
    await firestore
        .collection("school")
        .orderBy("timestamp", descending: true)
        .get()
        .then((value) => value.docs.forEach((element) =>
            schoolModel.add(SchoolModel.fromJson(element.data()))));
    this.schoolModel = schoolModel;
    notifyListeners();
  }

  mUpdateTokenAndGeoPoint({
    // required String token,
    required GeoPoint geoPoint,
  }) async {
    String? number = Shared.pref.getString("number");
    await firestore.collection("users").doc(number).update({
      // "token": token,
      "geoPoint": geoPoint,
    });
    notifyListeners();
  }

  mUploadDocument() async {
    String? number = Shared.pref.getString("number");
    DocumentReference reference = firestore.collection("users").doc();
    String id = reference.id;
    ///////////Documents/////////
    String documentFront;
    String documentBack;
    if (documentFrontBytes != null) {
      final uploadingdocumentFront = await FirebaseStorage.instance
          .ref("Document Images/$id$documentFrontName")
          .putData(documentFrontBytes)
          .onError((error, stackTrace) {
        throw error!;
      });
      documentFront = await uploadingdocumentFront.ref.getDownloadURL();
    } else {
      documentFront = "";
    }

    if (documentBackBytes != null) {
      final uploadingdocumentBack = await FirebaseStorage.instance
          .ref("Document Images/$id$documentBackName")
          .putData(documentBackBytes)
          .onError((error, stackTrace) {
        throw error!;
      });
      documentBack = await uploadingdocumentBack.ref.getDownloadURL();
    } else {
      documentBack = "";
    }
    await firestore.collection("users").doc(number).update({
      "documentFront": documentFront,
      "documentBack": documentBack,
      "status": "Approved",
    });
    notifyListeners();
  }

  List<BusRoutesModel> busRoutesModel = [];
  bool valueBus = false;
  mGetBusRoutes() async {
    List<BusRoutesModel> busRoutesModel = [];
    await firestore
        .collection("school")
        .doc(userModel!.schoolId)
        .collection("bus")
        .orderBy("timestamp", descending: true)
        .get()
        .then((value) => value.docs.forEach((element) => busRoutesModel.add(
              BusRoutesModel.fromJson(element.data()),
            )));
    this.busRoutesModel = busRoutesModel;
    Timer(const Duration(seconds: 2), () {});
    await mGetTotalDistance();
    valueBus = true;
    notifyListeners();
  }

  List<double> distanceRoutes = [];
  mGetTotalDistance() async {
    try {
      for (var i = 0; i < busRoutesModel.length; i++) {
        List<Location> locations =
            await locationFromAddress(busRoutesModel[i].pickFrom!);
        double latitude = locations[0].latitude;
        double longitude = locations[0].longitude;
        double distanceInMeters = Geolocator.distanceBetween(
            geoPoint!.latitude, geoPoint!.longitude, latitude, longitude);
        busRoutesModel[i].distance = distanceInMeters;
      }
      busRoutesModel.sort((a, b) => a.distance!.compareTo(b.distance!));
      notifyListeners();
    } catch (e) {
      print(e);
    }

    notifyListeners();
  }

  Future<Uint8List> loadAssetImage(String assetPath) async {
    // Load image as byte data
    ByteData byteData = await rootBundle.load(assetPath);
    // Convert ByteData to Uint8List
    Uint8List imageBytes = byteData.buffer.asUint8List();

    // Create a codec to resize the image
    ui.Codec codec = await ui.instantiateImageCodec(imageBytes,
        targetWidth: 180, targetHeight: 270);
    ui.FrameInfo frameInfo = await codec.getNextFrame();
    ui.Image resizedImage = frameInfo.image;

    // Convert the image to a byte array
    ByteData? byteDataResized =
        await resizedImage.toByteData(format: ui.ImageByteFormat.png);
    Uint8List resizedImageBytes = byteDataResized!.buffer.asUint8List();
    return resizedImageBytes;
  }

  List<Marker> restaurantMarkers = [];
  mUpdateAllMarkers() async {
    List<Marker> restaurantMarkers = [];
    Uint8List personIcon = await loadAssetImage("assets/images/person.png");
    Uint8List markerIcon = await loadAssetImage("assets/images/bus.png");
    for (var i = 0; i < busRoutesModel.length; i++) {
      List<Location> locations =
          await locationFromAddress(busRoutesModel[i].pickFrom!);
      double latitude = locations[0].latitude;
      double longitude = locations[0].longitude;
      double distanceInMeters = Geolocator.distanceBetween(
          geoPoint!.latitude, geoPoint!.longitude, latitude, longitude);
      restaurantMarkers.add(
        Marker(
          onTap: () {
            showDialogFunction(
                model: busRoutesModel[i], distance: distanceInMeters);
          },
          markerId: MarkerId("$i"),
          icon:
              BitmapDescriptor.fromBytes(markerIcon, size: const Size(10, 15)),
          // infoWindow: InfoWindow(title: "Distance : ${location}"),
          position: LatLng(
            latitude,
            longitude,
          ),
        ),
      );
    }

    restaurantMarkers.add(
      Marker(
        markerId: const MarkerId("Me"),
        infoWindow: const InfoWindow(title: "Me"),
        icon: BitmapDescriptor.fromBytes(personIcon, size: const Size(10, 15)),
        // position: const LatLng(28.972870, 77.041705),
        position: LatLng(geoPoint!.latitude, geoPoint!.longitude),
      ),
    );
    this.restaurantMarkers = restaurantMarkers;
    notifyListeners();
  }

  showDialogFunction({
    required BusRoutesModel model,
    required dynamic distance,
  }) {
    showDialog(
      context: navigatorKey.currentContext!,
      builder: (context) => AlertDialog(
        contentPadding: EdgeInsets.zero,
        title: Text(model.schoolName!),
        content: rideStatusCardBus(
            context: context,
            fromTime: model.timeFrom!,
            toTime: model.timeTo!,
            fromLocation: model.pickFrom!,
            toLocation: model.dropOff!,
            busNumber: model.busNumber!,
            riderName: model.driverName!,
            distance: distance,
            onTap: () {}),
      ),
    );
  }
}
