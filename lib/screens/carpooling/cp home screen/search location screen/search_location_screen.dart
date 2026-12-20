import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:matchmyride/main.dart';
import 'package:matchmyride/providers/ride_provider.dart';
import 'package:matchmyride/widgets/loading_dialogue.dart';
import 'package:provider/provider.dart';
import 'package:remixicon/remixicon.dart';
import '../../../../constant.dart';
import 'package:google_places_autocomplete_text_field/google_places_autocomplete_text_field.dart';
import 'package:google_places_autocomplete_text_field/model/prediction.dart';

class SearchLocationScreen extends StatefulWidget {
  final String text;
  final int index;
  const SearchLocationScreen(
      {super.key, required this.text, required this.index});

  @override
  State<SearchLocationScreen> createState() => _SearchLocationScreenState();
}

class _SearchLocationScreenState extends State<SearchLocationScreen> {
  final textController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
  @override
  void initState() {
    textController.text = widget.text;
    super.initState();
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

  Future<void> getCurrentPosition() async {
    RideProvider value = Provider.of<RideProvider>(context, listen: false);
    final hasPermission = await handleLocationPermission();
    if (!hasPermission) {
      return;
    }
    try {
      showDialog(
        context: navigatorKey.currentContext!,
        builder: (context) => loadingDialogue(),
      );
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      // Get the address from the coordinates
      List<Placemark> placeMarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );
      Placemark place = placeMarks[0];
      String address =
          "${place.locality}, ${place.administrativeArea}, ${place.country}";
      if (widget.index == 1) {
        value.mUpdateGeopointForPic(
            geoPointPickOff: GeoPoint(position.latitude, position.longitude));
      } else {
        value.mUpdateGeopointForDrop(
            geoPointDropOff: GeoPoint(position.latitude, position.longitude));
      }
      Navigator.pop(navigatorKey.currentContext!);
      Navigator.pop(navigatorKey.currentContext!, address);
    } catch (e) {
      debugPrint("error = $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<RideProvider>(
      builder: (context, value, child) => Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
            child: Form(
              key: formKey,
              autovalidateMode: autovalidateMode,
              child: GooglePlacesAutoCompleteTextFormField(
                textEditingController: textController,
                googleAPIKey: yourGoogleAPIKey,
                decoration: InputDecoration(
                  filled: true,
                  contentPadding: const EdgeInsets.fromLTRB(5, 5, 5, 5),
                  isDense: false,
                  hintText: "Search Address",
                  counterText: '',
                  fillColor: white,
                  prefixIcon: IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(
                      Remix.arrow_left_s_line,
                      size: 22,
                      color: black,
                    ),
                  ),
                  suffixIcon: SizedBox(
                    width: queryWidth * 0.2,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        GestureDetector(
                          onTap: () {
                            textController.clear();
                          },
                          child: const Icon(
                            Remix.close_line,
                            size: 22,
                            color: black,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context, textController.text);
                          },
                          child: const Icon(
                            Icons.send,
                            size: 22,
                            color: black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: Colors.transparent,
                      width: 1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: Colors.transparent,
                      width: 1,
                    ),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: Colors.transparent,
                      width: 1,
                    ),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: Colors.transparent,
                      width: 1,
                    ),
                  ),
                ),
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'Please enter some text';
                  }
                  return null;
                },
                maxLines: 1,
                overlayContainer: (child) => Material(
                  elevation: 1.0,
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  child: child,
                ),
                getPlaceDetailWithLatLng: (prediction) {
                  if (widget.index == 1) {
                    value.mUpdateGeopointForPic(
                        geoPointPickOff: GeoPoint(double.parse(prediction.lat!),
                            double.parse(prediction.lng!)));
                  } else {
                    value.mUpdateGeopointForDrop(
                        geoPointDropOff: GeoPoint(double.parse(prediction.lat!),
                            double.parse(prediction.lng!)));
                  }
                },
                itmClick: (Prediction prediction) =>
                    textController.text = prediction.description!,
              ),
            ),

            // searchBar(
            //   controller: textController,
            //   hintText: "Search",
            //   prefixIcon: IconButton(
            //     onPressed: () {
            //       Navigator.pop(context);
            //     },
            //     icon: const Icon(
            //       Remix.arrow_left_s_line,
            //       size: 22,
            //       color: black,
            //     ),
            //   ),
            //   suffixIcon: SizedBox(
            //     width: queryWidth * 0.2,
            //     child: Row(
            //       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            //       children: [
            //         GestureDetector(
            //           onTap: () {
            //             textController.clear();
            //           },
            //           child: const Icon(
            //             Remix.close_line,
            //             size: 22,
            //             color: black,
            //           ),
            //         ),
            //         GestureDetector(
            //           onTap: () {
            //             Navigator.pop(context, textController.text);
            //           },
            //           child: const Icon(
            //             Icons.send,
            //             size: 22,
            //             color: black,
            //           ),
            //         ),
            //       ],
            //     ),
            //   ),
            // ),
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                //get current location
                ListTile(
                  onTap: () {
                    getCurrentPosition();
                  },
                  leading: const Icon(
                    Remix.focus_3_line,
                    size: 22,
                    color: black,
                  ),
                  title: const Text(
                    "Use current location",
                    style: TextStyle(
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
