import 'package:flutter/material.dart';
import 'package:matchmyride/constant.dart';

class ChatInputField extends StatelessWidget {
  final dynamic message;
  final void Function()? press;
  // String receiverId;
  const ChatInputField({
    super.key,
    required this.message,
    required this.press,
    // required this.receiverId,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        // horizontal: 15.0,
        vertical: 20.0 / 2,
      ),
      decoration: BoxDecoration(
        // color: Theme.of(context).scaffoldBackgroundColor,
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 4),
            blurRadius: 32,
            color: const Color(0xFF087949).withOpacity(0.08),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(40),
              ),
              child: Container(
                // padding: EdgeInsets.symmetric(
                //   horizontal: 20.0 * 0.01,
                // ),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Row(
                  children: [
                    const SizedBox(
                      width: 12,
                    ),
                    const Icon(
                      Icons.keyboard,
                      color: primaryColor,
                    ),
                    const SizedBox(width: 20.0 / 4),
                    Expanded(
                      child: TextField(
                        controller: message,
                        decoration: const InputDecoration(
                          hintText: "Type message",
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    //  const SizedBox(
                    //     width: 10,
                    //   ),
                    //   IconButton(
                    //     onPressed: () {
                    //       hidekeyboard(context);
                    //     },
                    //     icon:const Icon(Icons.attachment),
                    //     color: Theme.of(context)
                    //         .textTheme
                    //         .bodyText1!
                    //         .color!
                    //         .withOpacity(0.64),
                    //   ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 2),
          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            child: Container(
              height: 47,
              width: 47,
              decoration: BoxDecoration(
                color: primaryColor.withOpacity(0.05),
                shape: BoxShape.circle,
              ),
              child: IconButton(
                  onPressed: press,
                  icon: const Icon(Icons.send_sharp, color: primaryColor)),
            ),
          ),
        ],
      ),
    );
  }

  hidekeyboard(BuildContext context) {
    FocusScope.of(context).requestFocus(FocusNode());
  }
}
