import 'package:flutter/material.dart';
import 'package:matchmyride/main.dart';
import 'package:matchmyride/providers/ride_provider.dart';
import 'package:matchmyride/widgets/auth_button.dart';
import 'package:matchmyride/widgets/common_app_bar.dart';
import 'package:matchmyride/widgets/information_dialogue.dart';
import 'package:matchmyride/widgets/loading_dialogue.dart';
import 'package:matchmyride/widgets/rectangular_textfield.dart';
import 'package:provider/provider.dart';
import '../../../../../../constant.dart';

class CpAddAboutYourRideScreen extends StatefulWidget {
  final String pickFrom;
  final String dropOf;
  final String chooseDate;
  final int totalPerson;
  final String carName;
  final int amount;
  final String chooseTime;
  final String leftTime;
  const CpAddAboutYourRideScreen({
    super.key,
    required this.chooseDate,
    required this.dropOf,
    required this.pickFrom,
    required this.totalPerson,
    required this.carName,
    required this.amount,
    required this.chooseTime,
    required this.leftTime,
  });
  @override
  State<CpAddAboutYourRideScreen> createState() =>
      _CpAddAboutYourRideScreenState();
}

class _CpAddAboutYourRideScreenState extends State<CpAddAboutYourRideScreen> {
  final TextEditingController addAboutController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Consumer<RideProvider>(
      builder: (context, value, child) => Scaffold(
        appBar: commonAppBar(
          title: "Add about your ride",
        ),
        bottomNavigationBar: Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: authButton(
              width: queryWidth,
              buttonText: "Publish ride",
              onPressed: () async {
                //loading
                showDialog(
                  context: navigatorKey.currentContext!,
                  builder: (context) => loadingDialogue(),
                );
                await value.mPostMyRide(
                  pickFrom: widget.pickFrom,
                  dropOff: widget.dropOf,
                  chooseTime: widget.chooseTime,
                  leftTime: widget.leftTime,
                  convenceName: widget.carName,
                  amount: widget.amount,
                  date: widget.chooseDate,
                  totalPerson: widget.totalPerson,
                  description: addAboutController.text,
                );
                Navigator.pop(navigatorKey.currentContext!);
                showDialog(
                  context: navigatorKey.currentContext!,
                  builder: (context) => informationDialogue(
                    text: "Your ride published",
                    onTapOk: () {
                      Navigator.pop(navigatorKey.currentContext!);
                      Navigator.pop(navigatorKey.currentContext!);
                      Navigator.pop(navigatorKey.currentContext!);
                      Navigator.pop(navigatorKey.currentContext!);
                    },
                  ),
                );
              },
            ),
          ),
        ),
        body: SafeArea(
          child: Scrollbar(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 15, 20, 15),
              child: Column(
                children: [
                  //heading
                  const Text(
                    "Anything to add about your ride?",
                    style: TextStyle(
                      color: black,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  //space
                  gap25,

                  //textfield
                  rectangularTextField(
                    label: "",
                    controller: addAboutController,
                    hintText:
                        "Flexible about where and when to meet? Not taking the motorway? Got limited space in your boot? Keep passengers in the loop.",
                    maxLines: 5,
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
