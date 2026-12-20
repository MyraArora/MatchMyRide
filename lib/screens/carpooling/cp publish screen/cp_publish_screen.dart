import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:matchmyride/main.dart';
import 'package:matchmyride/providers/validation_provider.dart';
import 'package:matchmyride/screens/auth%20screen/signup%20screen/upload%20id%20screen/upload_id_screen.dart';
import 'package:matchmyride/widgets/alert_dialogue_widget.dart';
import 'package:provider/provider.dart';
import '../../../constant.dart';
import '../../../widgets/underline_textfield.dart';
import '../cp home screen/add persons screen/add_persons_screen.dart';
import '../cp home screen/search location screen/search_location_screen.dart';
import '../cp navigation screen/cp_navigation_screen.dart';
import 'cp what is route screen/cp_what_is_your_route_screen.dart';

class CpPublishScreen extends StatefulWidget {
  const CpPublishScreen({super.key});

  @override
  State<CpPublishScreen> createState() => _CpPublishScreenState();
}

class _CpPublishScreenState extends State<CpPublishScreen> {
  final TextEditingController leavingFromController = TextEditingController();
  final TextEditingController goingToController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController personController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final TextEditingController offTimeController = TextEditingController();
  late DateTime pickedDate;
  bool btnStatus = false;

  @override
  void initState() {
    personController.text = "1";
    dateController.text = DateTime.now().toString().split(" ")[0];
    super.initState();
  }

  ///show date picker
  void calender() {
    DateTime initialDate;
    // if (dateController.text == "Today") {
    //   initialDate = DateTime.now();
    // } else if (dateController.text == "Tomorrow") {
    //   initialDate = DateTime.now().add(const Duration(days: 1));
    // } else {
    //   try {
    //     initialDate = DateFormat('dd/MM/yyyy').parse(dateController.text);
    //   } catch (e) {
    //     initialDate = DateTime.now();
    //   }
    // }
    initialDate = DateTime.now();
    showDatePicker(
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: primaryColor,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: primaryColor,
              ),
            ),
          ),
          child: child!,
        );
      },
      context: context,
      initialDate: initialDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2025),
    ).then((v) {
      setState(() {
        pickedDate = v!;
        dateController.text = v.toString().split(" ")[0];
      });
    });
  }

  ///show time picker
  void pickTime() {
    TimeOfDay initialTime = TimeOfDay.now();
    showTimePicker(
      context: context,
      initialTime: initialTime,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: primaryColor,
              secondary: canvasColor,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: primaryColor,
              ),
            ),
          ),
          child: child!,
        );
      },
    ).then((selectedTime) {
      if (selectedTime != null) {
        setState(() {
          final now = DateTime.now();
          final selectedDateTime = DateTime(now.year, now.month, now.day,
              selectedTime.hour, selectedTime.minute);
          timeController.text =
              DateFormat('hh:mm a').format(selectedDateTime); // Format time
        });
      }
    });
  }

  ///show time picker
  void offPickTime() {
    TimeOfDay initialTime = TimeOfDay.now();
    showTimePicker(
      context: context,
      initialTime: initialTime,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: primaryColor,
              secondary: canvasColor,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: primaryColor,
              ),
            ),
          ),
          child: child!,
        );
      },
    ).then((selectedTime) {
      if (selectedTime != null) {
        setState(() {
          final now = DateTime.now();
          final selectedDateTime = DateTime(now.year, now.month, now.day,
              selectedTime.hour, selectedTime.minute);
          offTimeController.text =
              DateFormat('hh:mm a').format(selectedDateTime); // Format time
        });
      }
    });
  }

  /// Swap the values of leavingFromController and goingToController
  void swapLocations() {
    final leavingFromText = leavingFromController.text;
    final goingToText = goingToController.text;
    setState(() {
      leavingFromController.text = goingToText;
      goingToController.text = leavingFromText;
    });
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
            title: const Text("Publish"),
          ),
          body: SafeArea(
            child: Scrollbar(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    //animation
                    Lottie.asset(
                      "assets/lottie/publish.json",
                      fit: BoxFit.scaleDown,
                      width: queryWidth,
                    ),

                    Container(
                      width: queryWidth * 0.9,
                      decoration: BoxDecoration(
                        color: white,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(15, 10, 15, 0),
                            child: Column(
                              children: [
                                //leaving field
                                underLineTextField(
                                  controller: leavingFromController,
                                  readOnly: true,
                                  hintText: "Pickup from",
                                  prefixIcon: const Icon(
                                    Icons.radio_button_checked,
                                    size: 20,
                                    color: black,
                                  ),
                                  suffixIcon: goingToController.text.isNotEmpty
                                      ? IconButton(
                                          onPressed: () {
                                            swapLocations();
                                          },
                                          icon: const Icon(
                                            Icons.swap_vert,
                                            size: 22,
                                            color: black,
                                          ),
                                        )
                                      : null,
                                  onTap: () async {
                                    final selectedLocation =
                                        await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            SearchLocationScreen(
                                          text: leavingFromController.text,
                                          index: 1,
                                        ),
                                      ),
                                    );
                                    if (selectedLocation != null) {
                                      setState(() {
                                        leavingFromController.text =
                                            "1 $selectedLocation";
                                        btnStatus = leavingFromController
                                                    .text.isNotEmpty &&
                                                goingToController
                                                    .text.isNotEmpty
                                            ? true
                                            : false;
                                      });
                                    }
                                  },
                                ),

                                //space
                                gap10,

                                //going to field
                                underLineTextField(
                                  controller: goingToController,
                                  hintText: "Drop off",
                                  readOnly: true,
                                  prefixIcon: const Icon(
                                    Icons.radio_button_checked,
                                    size: 20,
                                    color: black,
                                  ),
                                  onTap: () async {
                                    final selectedLocation =
                                        await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            SearchLocationScreen(
                                          text: goingToController.text,
                                          index: 2,
                                        ),
                                      ),
                                    );
                                    if (selectedLocation != null) {
                                      setState(() {
                                        goingToController.text =
                                            "2 $selectedLocation";
                                        btnStatus = leavingFromController
                                                    .text.isNotEmpty &&
                                                goingToController
                                                    .text.isNotEmpty
                                            ? true
                                            : false;
                                      });
                                    }
                                  },
                                ),

                                //space
                                gap10,

                                //date field
                                underLineTextField(
                                  controller: dateController,
                                  hintText: "Choose Date",
                                  readOnly: true,
                                  prefixIcon: const Icon(
                                    Icons.calendar_month,
                                    size: 20,
                                    color: black,
                                  ),
                                  onTap: () {
                                    calender();
                                  },
                                ),

                                //space
                                gap10,

                                //time field
                                underLineTextField(
                                  controller: timeController,
                                  hintText: "Choose Time",
                                  readOnly: true,
                                  prefixIcon: const Icon(
                                    Icons.timer_sharp,
                                    size: 20,
                                    color: black,
                                  ),
                                  onTap: () {
                                    pickTime();
                                  },
                                ),

                                //space
                                gap10,

                                //time field
                                underLineTextField(
                                  controller: offTimeController,
                                  hintText: "Left Time",
                                  readOnly: true,
                                  prefixIcon: const Icon(
                                    Icons.timer_sharp,
                                    size: 20,
                                    color: black,
                                  ),
                                  onTap: () {
                                    offPickTime();
                                  },
                                ),

                                //space
                                gap10,

                                //persons
                                underLineTextField(
                                  controller: personController,
                                  hintText: "Persons",
                                  readOnly: true,
                                  prefixIcon: const Icon(
                                    Icons.person,
                                    size: 20,
                                    color: black,
                                  ),
                                  onTap: () async {
                                    final selectedPersonCount =
                                        await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => AddPersonsScreen(
                                          number: personController.text.isEmpty
                                              ? 1
                                              : int.parse(
                                                  personController.text),
                                        ),
                                      ),
                                    );
                                    if (selectedPersonCount != null) {
                                      setState(() {
                                        personController.text =
                                            selectedPersonCount.toString();
                                      });
                                    }
                                  },
                                ),
                              ],
                            ),
                          ),

                          //space
                          gap10,

                          ///search button
                          GestureDetector(
                            onTap: btnStatus
                                ? () {
                                    if (value.userModel!.status == "Approved") {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              CpWhatIsYourRouteScreen(
                                            chooseDate: dateController.text,
                                            dropOf: goingToController.text,
                                            pickFrom:
                                                leavingFromController.text,
                                            totalPerson: int.parse(
                                              personController.text,
                                            ),
                                            chooseTime: timeController.text,
                                            leftTime: offTimeController.text,
                                          ),
                                        ),
                                      );
                                    } else if (value.userModel!.status ==
                                        "Pending") {
                                      alertDialgueWidget(
                                        content:
                                            "To ensure your safety and the security of others, we require that all necessary documents be uploaded before you can publish your ride. This is a standard safety protocol. Please upload the required documents to proceed with publishing your ride.",
                                        onPressed: () {
                                          Navigator.pop(
                                              navigatorKey.currentContext!);
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (_) =>
                                                      const UploadIdScreen()));
                                        },
                                      );
                                    } else if (value.userModel!.status ==
                                        "Uploaded") {
                                      alertDialgueWidget(
                                        content:
                                            "Your document has been successfully uploaded. Please wait for approval. Once your document is approved, you will be able to publish your ride.",
                                        onPressed: () {
                                          Navigator.pop(
                                              navigatorKey.currentContext!);
                                        },
                                      );
                                    } else if (value.userModel!.status ==
                                        "Rejected") {
                                      alertDialgueWidget(
                                        content:
                                            "Your document has been rejected. Please upload it again, ensuring proper documentation. We appreciate your cooperation in this process.",
                                        onPressed: () {
                                          Navigator.pop(
                                              navigatorKey.currentContext!);
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (_) =>
                                                      const UploadIdScreen()));
                                        },
                                      );
                                    }
                                  }
                                : null,
                            child: Container(
                              height: 55,
                              decoration: BoxDecoration(
                                color: btnStatus
                                    ? primaryColor
                                    : primaryColor.withOpacity(0.4),
                                borderRadius: const BorderRadius.only(
                                  bottomLeft: Radius.circular(15),
                                  bottomRight: Radius.circular(15),
                                ),
                              ),
                              child: const Center(
                                child: Text(
                                  "Submit",
                                  style: TextStyle(
                                    color: white,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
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
