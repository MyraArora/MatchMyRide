import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:lottie/lottie.dart';
import 'package:matchmyride/constant.dart';
import 'package:matchmyride/main.dart';
import 'package:matchmyride/providers/validation_provider.dart';
import 'package:matchmyride/screens/carpooling/cp%20home%20screen/search%20screen/search_screen.dart';
import 'package:matchmyride/widgets/alert_dialogue_widget.dart';
import 'package:provider/provider.dart';
import 'package:remixicon/remixicon.dart';
import '../../../widgets/exit_dialogue.dart';
import '../../../widgets/underline_textfield.dart';
import '../../auth screen/signup screen/upload id screen/upload_id_screen.dart';
import '../../student/setting screen/profile screen/profile_screen.dart';
import 'add persons screen/add_persons_screen.dart';
import 'search location screen/search_location_screen.dart';

class CpHomeScreen extends StatefulWidget {
  const CpHomeScreen({super.key});

  @override
  State<CpHomeScreen> createState() => _CpHomeScreenState();
}

class _CpHomeScreenState extends State<CpHomeScreen> {
  final TextEditingController leavingFromController = TextEditingController();
  final TextEditingController goingToController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController personController = TextEditingController();
  late DateTime pickedDate;
  bool btnStatus = false;

  @override
  void initState() {
    Provider.of<ValidationProvider>(context, listen: false).mGetUserStream();
    personController.text = "1";
    dateController.text = DateTime.now().toString().split(" ")[0];
    super.initState();
    _getCurrentPosition();
  }

  // Handle location permission
  Future<bool> handleLocationPermission() async {
    bool serviceEnabled;
    LocationPermission permission;
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return false;
    }
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false;
      }
    }
    if (permission == LocationPermission.deniedForever) {
      return false;
    }
    return true;
  }

  /// Get current position and update map center
  Future<void> _getCurrentPosition() async {
    ValidationProvider value =
        Provider.of<ValidationProvider>(context, listen: false);

    final hasPermission = await handleLocationPermission();
    if (!hasPermission) {
      return;
    }
    try {
      print("object");
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      print("object 1");
      print(position.latitude);
      print(position.longitude);
      value.mUpdateCureentPostion(
          geoPoint: GeoPoint(position.latitude, position.longitude));
      print("object 2");
      // String? token = await FirebaseMessaging.instance.getToken();
      value.mUpdateTokenAndGeoPoint(
        geoPoint: GeoPoint(position.latitude, position.longitude),
        // token: token!,
      );
      value.findAddressFromGeoPoints(position.latitude, position.longitude);
    } catch (e) {
      debugPrint("error = $e");
    } finally {}
  }

  ///show date picker
  void calender() {
    DateTime initialDate;
    // if (dateController.text == "Today") {
    //   initialDate = DateTime.now();
    // } else if (dateController.text == "Tomorrow") {
    //   initialDate = DateTime.now().add(const Duration(days: 1));
    // } else {
    //   try {
    //     initialDate = DateFormat('dd/MM/yyyy').parse(dateController.text);
    //   } catch (e) {
    initialDate = DateTime.now();
    //   }
    // }
    showDatePicker(
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: primaryColor,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: primaryColor,
              ),
            ),
          ),
          child: child!,
        );
      },
      context: context,
      initialDate: initialDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2025),
    ).then((v) {
      setState(() {
        pickedDate = v!;
        dateController.text = v.toString().split(" ")[0];
      });
    });
  }

  /// Swap the values of leavingFromController and goingToController
  void swapLocations() {
    final leavingFromText = leavingFromController.text;
    final goingToText = goingToController.text;
    setState(() {
      leavingFromController.text = goingToText;
      goingToController.text = leavingFromText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ValidationProvider>(
      builder: (context, value, child) => PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool didPop, Object? result) {
          if (didPop) {
            return;
          }
          if (context.mounted) {
            showDialog(
              barrierDismissible: true,
              context: context,
              builder: (BuildContext context) => exitDialogue(
                context: context,
                onTapNo: () {
                  Navigator.of(context).pop(false);
                },
                onTapYes: () {
                  SystemChannels.platform.invokeMethod('SystemNavigator.pop');
                },
              ),
            );
          }
        },
        child: Scaffold(
          appBar: AppBar(
            titleSpacing: 10,
            automaticallyImplyLeading: false,
            actions: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProfileScreen(),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: CircleAvatar(
                    radius: 16,
                    backgroundImage: NetworkImage(value.userModel!.profile!),
                    //foregroundImage: NetworkImage(""),
                  ),
                ),
              ),
            ],
            title: Row(
              children: [
                //location icon
                const Icon(
                  Remix.map_pin_line,
                  size: 20,
                  color: white,
                ),

                //space
                const SizedBox(
                  width: 10,
                ),

                //current location
                SizedBox(
                  width: 230,
                  child: Text(
                    value.currentLocation == null
                        ? "Loading...."
                        : value.currentLocation!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  //animation
                  Lottie.asset(
                    "assets/lottie/car.json",
                    fit: BoxFit.scaleDown,
                    width: queryWidth,
                  ),

                  //space
                  gap25,

                  Container(
                    width: queryWidth * 0.9,
                    decoration: BoxDecoration(
                      color: white,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(15, 10, 15, 0),
                          child: Column(
                            children: [
                              //leaving field
                              underLineTextField(
                                controller: leavingFromController,
                                readOnly: true,
                                hintText: "Leaving from",
                                prefixIcon: const Icon(
                                  Icons.radio_button_checked,
                                  size: 20,
                                  color: black,
                                ),
                                suffixIcon: goingToController.text.isNotEmpty
                                    ? IconButton(
                                        onPressed: () {
                                          swapLocations();
                                        },
                                        icon: const Icon(
                                          Icons.swap_vert,
                                          size: 22,
                                          color: black,
                                        ),
                                      )
                                    : null,
                                onTap: () async {
                                  final selectedLocation = await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          SearchLocationScreen(
                                        text: leavingFromController.text,
                                        index: 1,
                                      ),
                                    ),
                                  );
                                  if (selectedLocation != null) {
                                    setState(() {
                                      leavingFromController.text =
                                          "1 $selectedLocation";
                                      btnStatus = leavingFromController
                                                  .text.isNotEmpty &&
                                              goingToController.text.isNotEmpty
                                          ? true
                                          : false;
                                    });
                                  }
                                },
                              ),

                              //space
                              gap10,

                              //going to field
                              underLineTextField(
                                controller: goingToController,
                                hintText: "Going to",
                                readOnly: true,
                                prefixIcon: const Icon(
                                  Icons.radio_button_checked,
                                  size: 20,
                                  color: black,
                                ),
                                onTap: () async {
                                  final selectedLocation = await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          SearchLocationScreen(
                                        text: goingToController.text,
                                        index: 2,
                                      ),
                                    ),
                                  );
                                  if (selectedLocation != null) {
                                    setState(() {
                                      goingToController.text =
                                          "2 $selectedLocation";
                                      btnStatus = leavingFromController
                                                  .text.isNotEmpty &&
                                              goingToController.text.isNotEmpty
                                          ? true
                                          : false;
                                    });
                                  }
                                },
                              ),

                              //space
                              gap10,

                              //date field
                              underLineTextField(
                                controller: dateController,
                                hintText: "Choose Date",
                                readOnly: true,
                                prefixIcon: const Icon(
                                  Icons.calendar_month,
                                  size: 20,
                                  color: black,
                                ),
                                onTap: () {
                                  calender();
                                },
                              ),

                              //space
                              gap10,

                              //persons
                              underLineTextField(
                                controller: personController,
                                hintText: "Persons",
                                readOnly: true,
                                prefixIcon: const Icon(
                                  Icons.person,
                                  size: 20,
                                  color: black,
                                ),
                                onTap: () async {
                                  final selectedPersonCount =
                                      await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => AddPersonsScreen(
                                        number: personController.text.isEmpty
                                            ? 1
                                            : int.parse(personController.text),
                                      ),
                                    ),
                                  );
                                  if (selectedPersonCount != null) {
                                    setState(() {
                                      personController.text =
                                          selectedPersonCount.toString();
                                    });
                                  }
                                },
                              ),
                            ],
                          ),
                        ),

                        //space
                        gap10,

                        ///search button
                        GestureDetector(
                          onTap: btnStatus
                              ? () {
                                  if (value.userModel!.status == "Approved") {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => SearchScreen(
                                          from: leavingFromController.text,
                                          to: goingToController.text,
                                          date: DateTime.parse(
                                                  dateController.text)
                                              .millisecondsSinceEpoch,
                                          person:
                                              int.parse(personController.text),
                                        ),
                                      ),
                                    );
                                  } else if (value.userModel!.status ==
                                      "Pending") {
                                    alertDialgueWidget(
                                      content:
                                          "To ensure your safety and the security of others, we require that all necessary documents be uploaded before you can book your ride. This is a standard safety protocol. Please upload the required documents to proceed with book your ride.",
                                      onPressed: () {
                                        Navigator.pop(
                                            navigatorKey.currentContext!);
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (_) =>
                                                    const UploadIdScreen()));
                                      },
                                    );
                                  } else if (value.userModel!.status ==
                                      "Uploaded") {
                                    alertDialgueWidget(
                                      content:
                                          "Your document has been successfully uploaded. Please wait for approval. Once your document is approved, you will be able to book your ride.",
                                      onPressed: () {
                                        Navigator.pop(
                                            navigatorKey.currentContext!);
                                      },
                                    );
                                  } else if (value.userModel!.status ==
                                      "Rejected") {
                                    alertDialgueWidget(
                                      content:
                                          "Your document has been rejected. Please upload it again, ensuring proper documentation. We appreciate your cooperation in this process.",
                                      onPressed: () {
                                        Navigator.pop(
                                            navigatorKey.currentContext!);
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (_) =>
                                                    const UploadIdScreen()));
                                      },
                                    );
                                  }
                                }
                              : null,
                          child: Container(
                            height: 55,
                            decoration: BoxDecoration(
                              color: btnStatus
                                  ? primaryColor
                                  : primaryColor.withOpacity(0.4),
                              borderRadius: const BorderRadius.only(
                                bottomLeft: Radius.circular(15),
                                bottomRight: Radius.circular(15),
                              ),
                            ),
                            child: const Center(
                              child: Text(
                                "Search",
                                style: TextStyle(
                                  color: white,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
