import 'dart:async';
import 'package:flutter/material.dart';
import 'package:matchmyride/providers/validation_provider.dart';
import 'package:provider/provider.dart';
import '../../constant.dart';
import '../../main.dart';
import '../../widgets/shared_preferance.dart';
import '../auth screen/sign in screen/sign_in_screen.dart';
import '../carpooling/cp navigation screen/cp_navigation_screen.dart';
import '../student/navigation screen/navigation_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    mUpdate();
    super.initState();
  }

  mUpdate() async {
    // Shared.pref.clear();
    String? number = Shared.pref.getString("number");
    if (number != null) {
      Timer(const Duration(milliseconds: 3000), () async {
        ValidationProvider value =
            Provider.of<ValidationProvider>(context, listen: false);
        await value.mGetUser(number: number);
        if (value.userModel!.role == 0) {
          Navigator.pushReplacement(
            navigatorKey.currentContext!,
            MaterialPageRoute(
                builder: (context) => const NavigationScreen(
                      index: 0,
                    )),
          );
        } else {
          Navigator.pushReplacement(
            navigatorKey.currentContext!,
            MaterialPageRoute(
                builder: (context) => const CpNavigationScreen(
                      index: 0,
                    )),
          );
        }
      });
    } else {
      Timer(const Duration(milliseconds: 3000), () async {
        Navigator.pushReplacement(
          navigatorKey.currentContext!,
          MaterialPageRoute(builder: (context) => const SignInScreen()),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    queryWidth = MediaQuery.of(context).size.width;
    queryHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: primaryColor,
      appBar: AppBar(
        backgroundColor: primaryColor,
        toolbarHeight: 0,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Container(
              height: 140,
              width: 140,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: logo,
                ),
              ),
            ),
          ),
          const Text(
            "Match My Ride",
            style: TextStyle(
              color: white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
