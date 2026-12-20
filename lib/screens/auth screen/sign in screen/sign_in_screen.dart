import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lottie/lottie.dart';
import 'package:matchmyride/constant.dart';
import 'package:matchmyride/providers/validation_provider.dart';
import 'package:matchmyride/widgets/auth_button.dart';
import 'package:matchmyride/widgets/loading_dialogue.dart';
import 'package:matchmyride/widgets/rectangular_textfield.dart';
import 'package:provider/provider.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController mobileNumberController = TextEditingController();
  bool btnStatus = false;
  @override
  Widget build(BuildContext context) {
    return Consumer<ValidationProvider>(
      builder: (context, value, child) => Scaffold(
        appBar: AppBar(
          toolbarHeight: 0,
          backgroundColor: scaffoldBackgroundColor,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(10, 40, 10, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                //animation
                Lottie.asset(
                  height: 150,
                  "assets/lottie/login.json",
                  fit: BoxFit.scaleDown,
                ),

                //space
                gap25,

                //enter mobile number text
                const Text(
                  "Enter Mobile Number",
                  style: TextStyle(
                    color: black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                //space
                gap10,

                //subtitle
                const Text(
                  "We will send you One-Time-password to verify it's you",
                  style: TextStyle(
                    color: black,
                    fontSize: 14,
                  ),
                ),

                //space
                gap25,

                //mobile number text field
                Form(
                  key: formKey,
                  onChanged: () {
                    setState(() {
                      btnStatus = formKey.currentState!.validate();
                    });
                  },
                  child: rectangularTextField(
                    label: "",
                    autofocus: true,
                    controller: mobileNumberController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    maxLength: 10,
                    validator: (v) {
                      if (v == null || v.length != 10) {
                        return "* Please provide a valid 10 digits mobile number";
                      }
                      return null;
                    },
                    prefixIcon: const Padding(
                      padding: EdgeInsets.fromLTRB(10, 12, 0, 0),
                      child: Text(
                        "+91",
                        style: TextStyle(
                          color: black,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ),

                //space
                gap25,

                //next button
                authButton(
                  buttonText: "Continue",
                  width: queryWidth,
                  onPressed: btnStatus
                      ? () async {
                          if (formKey.currentState!.validate()) {
                            showDialog<String>(
                              barrierDismissible: false,
                              context: context,
                              builder: (BuildContext context) =>
                                  loadingDialogue(),
                            );
                            await value.sentOTP(mobileNumberController.text);
                          }
                        }
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
