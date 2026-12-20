import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:matchmyride/providers/validation_provider.dart';
import 'package:matchmyride/widgets/loading_dialogue.dart';
import 'package:provider/provider.dart';

import '../../../../../constant.dart';

class MapsTab extends StatefulWidget {
  const MapsTab({super.key});

  @override
  State<MapsTab> createState() => _MapsTabState();
}

class _MapsTabState extends State<MapsTab> {
  final Completer<GoogleMapController> _controller = Completer();
  LatLng _center = const LatLng(45.521563, -122.677433);
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    Provider.of<ValidationProvider>(context, listen: false).mGetUserStream();
    _getCurrentPosition();
  }

  void _onMapCreated(GoogleMapController controller) {
    if (!_controller.isCompleted) {
      _controller.complete(controller);
    }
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
    setState(() {
      _isLoading = true;
    });
    final hasPermission = await handleLocationPermission();
    if (!hasPermission) {
      setState(() {
        _isLoading = false;
      });
      return;
    }
    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      await value.mUpdateCureentPostion(
          geoPoint: GeoPoint(position.latitude, position.longitude));
      // await value.mUpdateCureentPostion(
      //     geoPoint:const GeoPoint(28.972870, 77.041705));

      await value.mGetBusRoutes();
      await value.mUpdateAllMarkers();
// 28.972870, 77.041705
      // String? token = await FirebaseMessaging.instance.getToken();
      await value.mUpdateTokenAndGeoPoint(
        geoPoint: GeoPoint(position.latitude, position.longitude),
        // token: token!,
      );
      value.findAddressFromGeoPoints(position.latitude, position.longitude);
      LatLng newCenter = LatLng(position.latitude, position.longitude);

      // value.findAddressFromGeoPoints(28.972870, 77.041705);
      // LatLng newCenter =const LatLng(28.972870, 77.041705);
      final GoogleMapController controller = await _controller.future;
      controller.animateCamera(CameraUpdate.newLatLng(newCenter));
      setState(() {
        _center = newCenter;
       
      });
    } catch (e) {
      debugPrint("error = $e");
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ValidationProvider>(
      builder: (context, value, child) => Stack(
        children: [
          GoogleMap(
            onMapCreated: _onMapCreated,
            mapType: MapType.terrain,
            initialCameraPosition: CameraPosition(
              target: _center,
              zoom: 15,
            ),
            markers: Set<Marker>.of(value.restaurantMarkers),
          ),

          ///loading
          if (_isLoading)
            Center(
              child: loadingDialogue(),
            ),

          ///current location floating button
          Positioned(
            bottom: 16,
            left: 16,
            child: FloatingActionButton(
              backgroundColor: white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(100),
              ),
              onPressed: _getCurrentPosition,
              child: const Icon(
                Icons.my_location,
                color: primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
