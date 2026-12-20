import 'package:flutter/material.dart';
import 'package:matchmyride/providers/validation_provider.dart';
import 'package:matchmyride/screens/carpooling/cp%20publish%20screen/cp%20what%20is%20route%20screen/cp%20set%20your%20price%20screen/cp_set_your_price_screen.dart';
import 'package:matchmyride/widgets/common_app_bar.dart';
import 'package:matchmyride/widgets/rectangular_textfield.dart';
import 'package:provider/provider.dart';

import '../../../../constant.dart';
import 'cp set your price screen/cp add about your ride screen/cp_add_about_your_ride_screen.dart';

class CpWhatIsYourRouteScreen extends StatefulWidget {
  final String pickFrom;
  final String dropOf;
  final String chooseDate;
  final int totalPerson;
  final String chooseTime;
  final String leftTime;
  const CpWhatIsYourRouteScreen({
    super.key,
    required this.chooseDate,
    required this.dropOf,
    required this.pickFrom,
    required this.totalPerson,
    required this.chooseTime,
    required this.leftTime,
  });

  @override
  State<CpWhatIsYourRouteScreen> createState() =>
      _CpWhatIsYourRouteScreenState();
}

class _CpWhatIsYourRouteScreenState extends State<CpWhatIsYourRouteScreen> {
  TextEditingController carName = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Consumer<ValidationProvider>(
      builder: (context, value, child) => Scaffold(
        appBar: commonAppBar(
          title: "What is your Car name?",
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100),
          ),
          onPressed: carName.text.isEmpty
              ? null
              : () {
                  if (value.userModel!.recurring == "Yes") {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CpAddAboutYourRideScreen(
                          chooseDate: widget.chooseDate,
                          dropOf: widget.dropOf,
                          pickFrom: widget.pickFrom,
                          totalPerson: widget.totalPerson,
                          carName: carName.text,
                          amount: 0,
                          chooseTime: widget.chooseTime,
                          leftTime: widget.leftTime,
                        ),
                      ),
                    );
                  } else {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CpSetYourPriceScreen(
                          chooseDate: widget.chooseDate,
                          dropOf: widget.dropOf,
                          pickFrom: widget.pickFrom,
                          totalPerson: widget.totalPerson,
                          carName: carName.text,
                          chooseTime: widget.chooseTime,
                          leftTime: widget.leftTime,
                        ),
                      ),
                    );
                  }
                },
          child: const Icon(
            Icons.arrow_forward,
            size: 28,
            color: white,
          ),
        ),
        body: SafeArea(
          child: Scrollbar(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  rectangularTextField(
                      label: "Car Name",
                      controller: carName,
                      prefixIcon: const Icon(Icons.car_repair_outlined),
                      onChanged: (val) {
                        setState(() {});
                      }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
