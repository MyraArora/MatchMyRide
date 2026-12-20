import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:matchmyride/constant.dart';
import 'package:matchmyride/providers/validation_provider.dart';
import 'package:provider/provider.dart';

import 'package:remixicon/remixicon.dart';

import '../../../widgets/exit_dialogue.dart';
import '../setting screen/profile screen/profile_screen.dart';
import 'tabs/maps tab/maps_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<ValidationProvider>(context, listen: false).mGetUserStream();
    Provider.of<ValidationProvider>(context, listen: false).mGetBusRoutes();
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
            showDialog(
              barrierDismissible: true,
              context: context,
              builder: (BuildContext context) => exitDialogue(
                context: context,
                onTapNo: () {
                  Navigator.of(context).pop(false);
                },
                onTapYes: () {
                  SystemChannels.platform.invokeMethod('SystemNavigator.pop');
                },
              ),
            );
          }
        },
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            titleSpacing: 10,
            actions: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProfileScreen(),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: CircleAvatar(
                    radius: 16,
                    backgroundImage:
                        NetworkImage("${value.userModel!.profile}"),
                    //foregroundImage: NetworkImage(""),
                  ),
                ),
              ),
            ],
            title: Row(
              children: [
                //location icon
                const Icon(
                  Remix.map_pin_line,
                  size: 20,
                  color: white,
                ),
        
                //space
                const SizedBox(
                  width: 10,
                ),
        
                //current location
                SizedBox(
                  width: 230,
                  child: Text(
                    value.currentLocation == null
                        ? "Loading...."
                        : value.currentLocation!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          body:const SafeArea(
            child: Column(
              children: [
                ///tab bar
                // TabBar(
                //   physics: const NeverScrollableScrollPhysics(),
                //   indicatorSize: TabBarIndicatorSize.tab,
                //   indicatorColor: primaryColor,
                //   labelColor: primaryColor,
                //   unselectedLabelColor: black.withOpacity(0.3),
                //   dividerHeight: 1,
                //   splashFactory: NoSplash.splashFactory,
                //   tabs: const [
                //     Tab(
                //       text: 'Maps',
                //     ),
                //     Tab(
                //       text: 'Routes',
                //     ),
                //   ],
                // ),
        
                ///tab bar view
                 Expanded(
                  child: MapsTab(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
