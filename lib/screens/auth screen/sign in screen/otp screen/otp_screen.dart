import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lottie/lottie.dart';
import 'package:matchmyride/constant.dart';
import 'package:matchmyride/main.dart';
import 'package:matchmyride/providers/validation_provider.dart';
import 'package:matchmyride/widgets/auth_button.dart';
import 'package:matchmyride/widgets/keys.dart';
import 'package:matchmyride/widgets/loading_dialogue.dart';
import 'package:matchmyride/widgets/rectangular_textfield.dart';
import 'package:otp_timer_button/otp_timer_button.dart';
import 'package:provider/provider.dart';
import 'package:remixicon/remixicon.dart';

class OtpScreen extends StatefulWidget {
  final String mobileNumber;
  const OtpScreen({super.key, required this.mobileNumber});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final List<TextEditingController> otpControllers =
      List.generate(6, (index) => TextEditingController());
  OtpTimerButtonController controller = OtpTimerButtonController();

  bool btnStatus = false;

  /// Move to next field or previous field based on input or backspace
  void handleInput(int currentIndex, String v) {
    if (v.isNotEmpty) {
      moveToNextField(currentIndex);
    } else if (currentIndex > 0) {
      FocusScope.of(context).previousFocus();
    }
    checkBtnStatus();
  }

  /// Move to next field function
  void moveToNextField(int currentIndex) {
    if (currentIndex < 5) {
      FocusScope.of(context).nextFocus();
    } else {
      FocusScope.of(context).unfocus();
      if (formKey.currentState!.validate()) {
        setState(() {
          btnStatus = true;
        });
        otpSubmission(
          value: Provider.of<ValidationProvider>(navigatorKey.currentContext!,
              listen: false),
        );
      }
    }
  }

  /// Check button status
  void checkBtnStatus() {
    setState(() {
      btnStatus =
          otpControllers.every((controller) => controller.text.isNotEmpty);
    });
  }

  ///---------OTP submission---------///
  void otpSubmission({required ValidationProvider value}) {
    showDialog(
      context: context,
      builder: (context) => loadingDialogue(),
    );
    String otp = otpControllers.map((controller) => controller.text).join();
    value.verifyOTP(otp, widget.mobileNumber);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ValidationProvider>(
      builder: (context, value, child) => Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(
              Remix.arrow_left_s_line,
              size: 25,
              color: black,
            ),
          ),
          backgroundColor: scaffoldBackgroundColor,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                //animation
                Lottie.asset(
                  height: 150,
                  "assets/lottie/otp.json",
                  fit: BoxFit.scaleDown,
                ),

                //enter mobile number text
                const Text(
                  "Verify Mobile Number",
                  style: TextStyle(
                    color: black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                //space
                gap10,

                //subtitle
                Text(
                  "We sent OTP code to verify your number +91${widget.mobileNumber}",
                  style: const TextStyle(
                    color: black,
                    fontSize: 14,
                  ),
                ),

                //space
                gap25,

                //mobile number text field
                Form(
                  key: formKey,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(6, (index) {
                      return rectangularTextField(
                        autofocus: true,
                        autofillHints: [AutofillHints.oneTimeCode],
                        width: 40,
                        label: "",
                        controller: otpControllers[index],
                        textAlign: TextAlign.center,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(1),
                        ],
                        onChanged: (v) => handleInput(index, v),
                      );
                    }),
                  ),
                ),

                //space
                gap15,

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      "Didn't receive the OTP?",
                      style: TextStyle(
                        color: black,
                        fontSize: 14,
                      ),
                    ),

                    ///otp timer button
                    OtpTimerButton(
                      controller: controller,
                      duration: 30,
                      textColor: black,
                      backgroundColor: primaryColor,
                      buttonType: ButtonType.text_button,
                      loadingIndicator: const CircularProgressIndicator(
                        strokeWidth: 1,
                      ),
                      loadingIndicatorColor: primaryColor,
                      text: const Text(
                        'Resend OTP',
                        style: TextStyle(
                          //color: primaryColor,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onPressed: () async {
                        controller.loading();
                        await value.resendOTP(widget.mobileNumber);
                        controller.startTimer();
                        Keys.scaffoldMessengerKey.currentState!.showSnackBar(
                          SnackBar(
                            backgroundColor: Colors.green,
                            duration: const Duration(seconds: 4),
                            content: Text(
                                "OTP resend sucessfully on your mobile number +91${widget.mobileNumber}"),
                          ),
                        );
                      },
                    ),
                  ],
                ),

                //space
                gap15,

                //next button
                authButton(
                  width: queryWidth,
                  buttonText: "Continue",
                  onPressed: btnStatus
                      ? () {
                          if (formKey.currentState!.validate()) {
                            otpSubmission(value: value);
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
