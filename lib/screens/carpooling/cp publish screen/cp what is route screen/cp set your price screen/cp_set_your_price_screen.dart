import 'package:flutter/material.dart';
import 'package:matchmyride/widgets/common_app_bar.dart';

import '../../../../../constant.dart';
import 'cp add about your ride screen/cp_add_about_your_ride_screen.dart';

class CpSetYourPriceScreen extends StatefulWidget {
  final String pickFrom;
  final String dropOf;
  final String chooseDate;
  final int totalPerson;
  final String carName;
  final String chooseTime;
  final String leftTime;
  const CpSetYourPriceScreen({
    super.key,
    required this.chooseDate,
    required this.dropOf,
    required this.pickFrom,
    required this.totalPerson,
    required this.carName,
    required this.chooseTime,
    required this.leftTime,
  });
  @override
  State<CpSetYourPriceScreen> createState() => _CpSetYourPriceScreenState();
}

class _CpSetYourPriceScreenState extends State<CpSetYourPriceScreen> {
  int priceCount = 10;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar(
        title: "Set your price per seat",
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100),
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CpAddAboutYourRideScreen(
                chooseDate: widget.chooseDate,
                dropOf: widget.dropOf,
                pickFrom: widget.pickFrom,
                totalPerson: widget.totalPerson,
                carName: widget.carName,
                amount: priceCount,
                chooseTime:widget.chooseTime,
                leftTime:widget.leftTime,
              ),
            ),
          );
        },
        child: const Icon(
          Icons.arrow_forward,
          size: 28,
          color: white,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 15, 20, 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //heading
              const Text(
                "Set your price per seat",
                style: TextStyle(
                  color: black,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),

              //space
              gap25,

              // Row for minus, count, and plus button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Minus button
                  IconButton(
                    onPressed: () {
                      setState(() {
                        if (priceCount > 10) priceCount -= 10;
                      });
                    },
                    icon: const Icon(Icons.remove),
                    color: Colors.white,
                    iconSize: 30,
                    padding: const EdgeInsets.all(10),
                    constraints: const BoxConstraints(),
                    splashRadius: 30,
                    // Rounded shape with a background
                    style: ElevatedButton.styleFrom(
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(5),
                      backgroundColor: priceCount == 10
                          ? primaryColor.withOpacity(0.3)
                          : primaryColor,
                    ),
                  ),

                  // Space between the buttons
                  const SizedBox(width: 20),

                  // Count display
                  Text(
                    '$priceCount',
                    style: const TextStyle(
                      fontSize: 100,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  // Space between the buttons
                  const SizedBox(width: 20),

                  // Plus button
                  IconButton(
                    onPressed: () {
                      setState(() {
                        priceCount += 10;
                      });
                    },
                    icon: const Icon(Icons.add),
                    color: Colors.white,
                    iconSize: 30,
                    padding: const EdgeInsets.all(10),
                    constraints: const BoxConstraints(),
                    splashRadius: 30,
                    // Rounded shape with a background
                    style: ElevatedButton.styleFrom(
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(5),
                      backgroundColor: primaryColor,
                    ),
                  ),
                ],
              ),

              //space
              gap25,

              //subtitle
              Text(
                "Consider increasing your price to better share your travel costs for this ride. You'll get passengers in no time !",
                style: TextStyle(
                  color: black.withOpacity(0.6),
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
