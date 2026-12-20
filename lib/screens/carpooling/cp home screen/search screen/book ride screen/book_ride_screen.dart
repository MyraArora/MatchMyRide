import 'package:flutter/material.dart';
import 'package:matchmyride/main.dart';
import 'package:matchmyride/models/publish_model.dart';
import 'package:matchmyride/providers/ride_provider.dart';
import 'package:matchmyride/widgets/auth_button.dart';
import 'package:matchmyride/widgets/common_app_bar.dart';
import 'package:matchmyride/widgets/information_dialogue.dart';
import 'package:matchmyride/widgets/loading_dialogue.dart';
import 'package:provider/provider.dart';
import 'package:remixicon/remixicon.dart';

import '../../../../../constant.dart';
import '../../../../../widgets/car_owner_tile.dart';
import '../../../../../widgets/ride_location_details_widget.dart';

class BookRideScreen extends StatefulWidget {
  const BookRideScreen({super.key, required this.model});
  final PublishModel model;
  @override
  State<BookRideScreen> createState() => _BookRideScreenState();
}

class _BookRideScreenState extends State<BookRideScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<RideProvider>(
      builder: (context, value, child) => Scaffold(
        appBar: commonAppBar(
          title: "Book ride",
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(8.0),
          child: authButton(
            width: queryWidth,
            buttonText: "Book",
            onPressed: () async{
              if (widget.model.requestPerson=="") {
                 showDialog(
                  context: navigatorKey.currentContext!,
                  builder: (context) => loadingDialogue(),
                );
                await value.mUpdateRide(id: widget.model.id!);
                Navigator.pop(navigatorKey.currentContext!);
                showDialog(
                  context: navigatorKey.currentContext!,
                  builder: (context) => informationDialogue(
                    text: "Your request have been send successfully.",
                    onTapOk: () {
                      Navigator.pop(navigatorKey.currentContext!);
                      Navigator.pop(navigatorKey.currentContext!);
                    },
                  ),
                );
              } else {
                 showDialog(
                  context: navigatorKey.currentContext!,
                  builder: (context) => informationDialogue(
                    text: "Already Request send from one person if the ride cancel the order then you will try again.",
                    onTapOk: () {
                      Navigator.pop(navigatorKey.currentContext!);
                      Navigator.pop(navigatorKey.currentContext!);
                    },
                  ),
                );
              }
                
            },
          ),
        ),
        body: SafeArea(
          child: Scrollbar(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(10, 15, 10, 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //date
                  Text(
                    readTimestamp(widget.model.date!),
                    style: const TextStyle(
                      color: black,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
      
                  //space
                  gap10,
      
                  ///ride location details
                  rideLocationDetailsWidget(
                    fromTime: widget.model.chooseTime!,
                    toTime: widget.model.leftTime!,
                    fromAddress: widget.model.pickFrom!,
                    toAddress: widget.model.dropOff!,
                  ),
      
                  //space
                  gap25,
      
                  //total price for 1 passenger
                  Container(
                    color: white,
                    child:  ListTile(
                      title: Text(
                        "Total price for ${widget.model.totalPerson} passenger",
                        style:const TextStyle(
                          color: black,
                          fontSize: 14,
                        ),
                      ),
                      trailing: Text(
                        "\u20b9 ${widget.model.amount}",
                        style:const TextStyle(
                          color: black,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
      
                  //space
                  gap25,
      
                  //car owner details
                  carOwnerTile(
                     name: widget.model.name!,
                    carName: widget.model.convenceName!,
                    imageUrl: widget.model.profile!,
                    mobileNumber: widget.model.number!,
                  ),
      
                  //space
                  gap25,
      
                  Container(
                    color: white,
                    child: ListTile(
                      leading: Icon(
                        Remix.calendar_schedule_line,
                        size: 22,
                        color: black.withOpacity(0.6),
                      ),
                      title: Text(
                        "Your booking won't be confirmed until the driver approves your request",
                        style: TextStyle(
                          color: black.withOpacity(0.6),
                          fontSize: 14,
                        ),
                      ),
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
