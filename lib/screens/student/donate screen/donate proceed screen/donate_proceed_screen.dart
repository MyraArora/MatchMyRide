import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:matchmyride/widgets/common_app_bar.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:remixicon/remixicon.dart';

import '../../../../constant.dart';
import '../../../../widgets/keys.dart';
import '../../../../widgets/upi_brands_logo.dart';





class DonateProceedScreen extends StatefulWidget {
  final String amount;
  const DonateProceedScreen({super.key, required this.amount});

  @override
  State<DonateProceedScreen> createState() => _DonateProceedScreenState();
}

class _DonateProceedScreenState extends State<DonateProceedScreen> {
  String upiId = "itthinkzone@ybl";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar(
        title: "Donate UPI",
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              ///qr code
              Container(
                padding: const EdgeInsets.fromLTRB(5, 5, 5, 5),
                width: 180,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white,
                ),
                child: Column(
                  children: [
                    QrImageView(
                      dataModuleStyle: const QrDataModuleStyle(
                        color: primaryColor,
                        dataModuleShape: QrDataModuleShape.circle,
                      ),
                      eyeStyle: const QrEyeStyle(
                        color: primaryColor,
                        eyeShape: QrEyeShape.circle,
                      ),
                      data: "upi://pay?pa=$upiId&pn=Match My Ride&tn=Order&am=${widget.amount}&cu=INR",
                      version: QrVersions.auto,
                      embeddedImage: const AssetImage(
                          "assets/images/mmr.png"
                      ),
                      //embeddedImage: logo,
                    ),

                    //rupees
                    Text(
                      "${widget.amount} \u20b9",
                      style: const TextStyle(
                        color: black,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),

              //space
              gap10,

              //upi id
              Container(
                width: queryWidth,
                height: 55,
                decoration: BoxDecoration(
                  color: white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: //upi id
                  Padding(
                    padding: const EdgeInsets.only(right: 15, left: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: SelectionArea(
                            child: Text(
                              upiId,
                              maxLines: 1,
                              style: const TextStyle(
                                color: black,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),

                        //copy button
                        InkWell(
                          borderRadius: BorderRadius.circular(100),
                          onTap: () async {
                            await Clipboard.setData( ClipboardData(text: upiId));
                            Keys.scaffoldMessengerKey.currentState!.showSnackBar(
                              SnackBar(
                                backgroundColor: Colors.green,
                                content: Text("Upi id : $upiId copied sucessfully !"),
                                duration: const Duration(seconds: 4),
                              ),
                            );
                          },
                          child: const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Icon(
                              Remix.file_copy_line,
                              size: 15,
                              color: black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              //space
              gap10,

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  upiBrandsLogo(brandName: "gpay"),
                  upiBrandsLogo(brandName: "paytm"),
                  upiBrandsLogo(brandName: "phonepay"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
