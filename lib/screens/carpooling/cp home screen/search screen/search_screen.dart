import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:matchmyride/constant.dart';
import 'package:matchmyride/providers/ride_provider.dart';
import 'package:matchmyride/widgets/common_app_bar.dart';
import 'package:matchmyride/widgets/ride_card.dart';
import 'package:provider/provider.dart';

import 'book ride screen/book_ride_screen.dart';

class SearchScreen extends StatefulWidget {
  final String from;
  final String to;
  final int date;
  final int person;
  const SearchScreen(
      {super.key,
      required this.from,
      required this.to,
      required this.date,
      required this.person});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  @override
  void initState() {
    super.initState();
    mUpdate();
  }

  mUpdate() async {
    RideProvider value = Provider.of<RideProvider>(context, listen: false);
    await value.mClearMyRideValue();
    await value.mGetMyRide(totalPerson: widget.person, date: widget.date);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<RideProvider>(
      builder: (context, value, child) => Scaffold(
        appBar: commonAppBar(
          title: "Search trip for ${widget.person} passengers",
        ),
        body: SafeArea(
          child: Scrollbar(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(10, 15, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //date
                  Text(
                    readTimestamp(widget.date),
                    style: const TextStyle(
                      color: black,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  //space
                  gap15,

                  //rides
                  value.valueMyRide == false
                      ? const SizedBox(
                          height: 200,
                          child: Center(
                            child: SpinKitFadingCircle(
                              color: primaryColor,
                              size: 50.0,
                            ),
                          ),
                        )
                      : value.valueMyRide == true && value.myRideModel.isEmpty
                          ? const SizedBox(
                              height: 200,
                              child: Center(
                                child: Text("No Ride Available"),
                              ),
                            )
                          : Column(
                              children: List.generate(value.myRideModel.length,
                                  (index) {
                                return rideCard(
                                  // rating: "0.0",
                                  amount: value.myRideModel[index].amount!
                                      .toDouble(),
                                  capacity: value
                                      .myRideModel[index].totalPerson!
                                      .toString(),
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => BookRideScreen(
                                          model: value.myRideModel[index],
                                        ),
                                      ),
                                    );
                                  },
                                  fromTime:
                                      value.myRideModel[index].chooseTime!,
                                  toTime: value.myRideModel[index].leftTime!,
                                  fromLocation:
                                      value.myRideModel[index].pickFrom!,
                                  toLocation: value.myRideModel[index].dropOff!,
                                  riderImageUrl:
                                      value.myRideModel[index].profile!,
                                  riderName: value.myRideModel[index].name!,
                                );
                              }),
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
