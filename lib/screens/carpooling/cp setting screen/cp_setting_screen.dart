import 'dart:io';

import 'package:flutter/material.dart';
import 'package:matchmyride/providers/validation_provider.dart';
import 'package:matchmyride/widgets/loading_dialogue.dart';
import 'package:provider/provider.dart';
import 'package:remixicon/remixicon.dart';
import 'package:url_launcher/url_launcher.dart';


import '../../../constant.dart';
import '../../../main.dart';
import '../../../widgets/log_out_dialogue.dart';
import '../../../widgets/profile_container.dart';
import '../../../widgets/setting_tile.dart';
import '../../../widgets/shared_preferance.dart';
import '../../auth screen/sign in screen/sign_in_screen.dart';
import '../../student/navigation screen/navigation_screen.dart';
import '../../student/setting screen/about us screen/about_us_screen.dart';
import '../../student/setting screen/privacy policy screen/privacy_policy_screen.dart';
import '../../student/setting screen/profile screen/profile_screen.dart';
import '../../student/setting screen/term and condition screen/term_and_condition_screen.dart';




class CpSettingScreen extends StatelessWidget {
  const CpSettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ValidationProvider>(
      builder: (context, value, child) => PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool didPop, Object? result) {
          if (didPop) {
            return;
          }
          Navigator.pushAndRemoveUntil(context,
              MaterialPageRoute(builder: (context)=> const NavigationScreen())
              , (route)=> false);
        },
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            titleSpacing: 15,
            centerTitle: true,
            title: const Text(
              'Settings',
            ),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(15, 15, 15, 15),
              child: Column(
                children: [
                  //profile picture and name
                  profileContainer(
                    name: '${value.userModel!.name}',
                    imageUrl: "${value.userModel!.profile}",
                  ),
      
                  //space
                  const SizedBox(height: 15,),
      
                  //profile
                  settingTile(
                      title: 'Profile',
                      subTitle: 'Manage your profile',
                      icon: Remix.user_fill,
                      color: primaryColor,
                      onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context)=> const ProfileScreen(),
                          ),
                        );
                      }
                  ),
      
                  //support
                  settingTile(
                      title: 'Support',
                      subTitle: 'Customer service',
                      icon: Remix.customer_service_2_fill,
                      color: primaryColor,
                      onTap: () async {
                        var contact = "+918708613559";
                        var androidUrl = "whatsapp://send?phone=$contact&text=Hi, I need some help";
                        var iosUrl = "https://wa.me/$contact?text=${Uri.parse('Hi, I need some help')}";
      
                        try{
                          if(Platform.isIOS){
                            await launchUrl(Uri.parse(iosUrl));
                          }
                          else{
                            await launchUrl(Uri.parse(androidUrl));
                          }
                        } on Exception{
                          // ignore: use_build_context_synchronously
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              backgroundColor: red,
                              duration: Duration(seconds: 2),
                              content: Text(
                                'WhatsApp is not installed.',
                                style: TextStyle(
                                  color: white,
                                ),
                              ),
                            ),
                          );
                        }
                      }
                  ),
      
                  //term and condition
                  // settingTile(
                  //     title: 'Donate',
                  //     subTitle: 'Read and accept our terms of service',
                  //     icon: Remix.hand_heart_fill,
                  //     color: Colors.deepPurple,
                  //     onTap: (){
                  //       Navigator.push(
                  //         context,
                  //         MaterialPageRoute(
                  //           builder: (context)=> const CpDonateScreen(),
                  //         ),
                  //       );
                  //     }
                  // ),
      
                  //term and condition
                  settingTile(
                      title: 'Term & Condition',
                      subTitle: 'Read and accept our terms of service',
                      icon: Remix.article_fill,
                      color: Colors.deepPurple,
                      onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context)=> const TermAndConditionScreen(),
                          ),
                        );
                      }
                  ),
      
                  //about us
                  settingTile(
                      title: 'About Us',
                      subTitle: 'View app information, version',
                      icon: Remix.information_fill,
                      color: Colors.orangeAccent,
                      onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context)=> const AboutUsScreen(),
                          ),
                        );
                      }
                  ),
      
                  //privacy policy
                  settingTile(
                      title: 'Privacy Policy',
                      subTitle: 'Learn about our data handling practices and policies',
                      icon: Remix.spy_fill,
                      color: Colors.green,
                      onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context)=> const PrivacyPolicyScreen(),
                          ),
                        );
                      }
                  ),
      
                  //logout
                  settingTile(
                      title: 'Log Out',
                      subTitle: 'Logging Out of $brandName',
                      icon: Remix.logout_circle_r_fill,
                      color: Colors.brown,
                      onTap: (){
                        showDialog(
                          barrierDismissible: true,
                          context: context,
                          builder: (BuildContext context) => logOutDialogue(
                            context: context,
                            onTapYes: () async {
                              showDialog(context: context, builder: (context)=> loadingDialogue());
                              await Shared.pref.clear();
                              Navigator.pushAndRemoveUntil(
                                navigatorKey.currentContext!,
                                MaterialPageRoute(
                                  builder: (context)=> const SignInScreen(),
                                ),
                                    (route)=> false,
                              );
                            },
                          ),
                        );
                      }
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
