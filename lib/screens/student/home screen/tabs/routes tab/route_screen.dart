import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:matchmyride/constant.dart';
import 'package:matchmyride/providers/validation_provider.dart';
import 'package:matchmyride/widgets/exit_dialogue.dart';
import 'package:provider/provider.dart';
import 'package:remixicon/remixicon.dart';

import '../../../setting screen/profile screen/profile_screen.dart';
import 'routes_tab.dart';

class BusRouteScreen extends StatefulWidget {
  const BusRouteScreen({super.key});

  @override
  State<BusRouteScreen> createState() => _BusRouteScreenState();
}

class _BusRouteScreenState extends State<BusRouteScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<ValidationProvider>(context, listen: false).mGetUserStream();
    Provider.of<ValidationProvider>(context, listen: false).mGetBusRoutes();
    _getCurrentPosition();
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
            automaticallyImplyLeading: false,
            titleSpacing: 10,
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
                    backgroundImage:
                        NetworkImage("${value.userModel!.profile}"),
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
          body: const SafeArea(
            child: Column(
              children: [
                Expanded(child: RoutesTab()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
