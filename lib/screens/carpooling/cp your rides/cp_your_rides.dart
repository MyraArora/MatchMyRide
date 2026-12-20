import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:matchmyride/constant.dart';
import 'package:matchmyride/providers/ride_provider.dart';
import 'package:provider/provider.dart';

import '../../../widgets/ride_status_card.dart';
import '../cp navigation screen/cp_navigation_screen.dart';
import 'ride plan screen/ride_plan_screen.dart';

class CpYourRides extends StatefulWidget {
  const CpYourRides({super.key});

  @override
  State<CpYourRides> createState() => _CpYourRidesState();
}

class _CpYourRidesState extends State<CpYourRides> {
  @override
  void initState() {
    super.initState();
    Provider.of<RideProvider>(context, listen: false).mGetMyPublish();
    Provider.of<RideProvider>(context, listen: false).mGetMyBookRide();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<RideProvider>(
      builder: (context, value, child) => PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool didPop, Object? result) {
          if (didPop) {
            return;
          }
          if (context.mounted) {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (context) => const CpNavigationScreen(),
              ),
              (route) => false,
            );
          }
        },
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            centerTitle: true,
            title: const Text("Your Rides"),
          ),
          body: SafeArea(
            child: Scrollbar(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(10, 15, 10, 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Your Publish",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    gap15,
                    value.valueMyPublish == false
                        ? const SizedBox(
                            height: 200,
                            child: Center(
                              child: SpinKitFadingCircle(
                                color: primaryColor,
                                size: 50.0,
                              ),
                            ),
                          )
                        : value.valueMyPublish == true &&
                                value.myPublishModel.isEmpty
                            ? const SizedBox(
                                height: 200,
                                child: Center(
                                  child: Text("No Publish Ride Available"),
                                ),
                              )
                            : Column(
                                children: List.generate(
                                    value.myPublishModel.length, (index) {
                                  return rideStatusCard(
                                    fromTime:
                                        value.myPublishModel[index].chooseTime!,
                                    toTime:
                                        value.myPublishModel[index].leftTime!,
                                    fromLocation:
                                        value.myPublishModel[index].pickFrom!,
                                    toLocation:
                                        value.myPublishModel[index].dropOff!,
                                    riderImageUrl:
                                        value.myPublishModel[index].profile!,
                                    riderName:
                                        value.myPublishModel[index].name!,
                                    status: value.myPublishModel[index].status!,
                                    date: readModernDate(
                                        value.myPublishModel[index].date!),
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => RidePlanScreen(
                                            model: value.myPublishModel[index],
                                            status: "Publish",
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                }),
                              ),
                    gap25,
                    const Text(
                      "Your Booking",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    gap15,
                    value.valueMyBookRide == false
                        ? const SizedBox(
                            height: 200,
                            child: Center(
                              child: SpinKitFadingCircle(
                                color: primaryColor,
                                size: 50.0,
                              ),
                            ),
                          )
                        : value.valueMyBookRide == true &&
                                value.myBookRideModel.isEmpty
                            ? const SizedBox(
                                height: 200,
                                child: Center(
                                  child: Text("No Book Ride Available"),
                                ),
                              )
                            : Column(
                                children: List.generate(
                                    value.myBookRideModel.length, (index) {
                                  return rideStatusCard(
                                    fromTime: value
                                        .myBookRideModel[index].chooseTime!,
                                    toTime:
                                        value.myBookRideModel[index].leftTime!,
                                    fromLocation:
                                        value.myBookRideModel[index].pickFrom!,
                                    toLocation:
                                        value.myBookRideModel[index].dropOff!,
                                    riderImageUrl:
                                        value.myBookRideModel[index].profile!,
                                    riderName:
                                        value.myBookRideModel[index].name!,
                                    status:
                                        value.myBookRideModel[index].status!,
                                    date: readModernDate(
                                        value.myBookRideModel[index].date!),
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => RidePlanScreen(
                                            model: value.myBookRideModel[index],
                                            status: "Booking",
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                }),
                              ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
