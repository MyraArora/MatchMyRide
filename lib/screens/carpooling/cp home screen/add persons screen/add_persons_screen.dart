import 'package:flutter/material.dart';
import 'package:matchmyride/widgets/common_app_bar.dart';

import '../../../../constant.dart';





class AddPersonsScreen extends StatefulWidget {
  final int number;
  const AddPersonsScreen({super.key, required this.number});

  @override
  State<AddPersonsScreen> createState() => _AddPersonsScreenState();
}

class _AddPersonsScreenState extends State<AddPersonsScreen> {
  int personCount = 1;

  @override
  void initState() {
    super.initState();
    personCount = widget.number;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar(
        title: "Add Persons",
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100),
        ),
        onPressed: (){
          Navigator.pop(context, personCount);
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
                "Number of seats to\nbook",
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
                        if (personCount > 1) personCount--;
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
                      backgroundColor: personCount == 1 ? primaryColor.withOpacity(0.3) : primaryColor,
                    ),
                  ),

                  // Space between the buttons
                  const SizedBox(width: 20),

                  // Count display
                  Text(
                    '$personCount',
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
                        if (personCount < 9) personCount++;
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
                      backgroundColor: personCount == 9 ? primaryColor.withOpacity(0.3) : primaryColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
