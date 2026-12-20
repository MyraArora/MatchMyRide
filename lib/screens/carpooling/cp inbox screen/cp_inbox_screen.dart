import 'package:flutter/material.dart';
import '../cp navigation screen/cp_navigation_screen.dart';




class CpInboxScreen extends StatefulWidget {
  const CpInboxScreen({super.key});

  @override
  State<CpInboxScreen> createState() => _CpInboxScreenState();
}

class _CpInboxScreenState extends State<CpInboxScreen> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, Object? result){
        if (didPop) {
          return;
        }
        if (context.mounted) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context)=> const CpNavigationScreen(),
            ),
                (route)=> false,
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          centerTitle: true,
          title:const Text("Inbox"),
        ),
        // body: SafeArea(
        //   child: Scrollbar(
        //     child: SingleChildScrollView(
        //       padding:const EdgeInsets.fromLTRB(0, 15, 0, 15),
        //       child: Column(
        //         children: List.generate(3, (index){
        //           return chatsTile(
        //             imageUrl: "",
        //             name: "sachin panchal",
        //             from: "sonipat",
        //             to: "delhi",
        //             onTap: (){
        //               Navigator.push(
        //                 context,
        //                 MaterialPageRoute(
        //                   builder: (context)=> CpChatsScreen(
        //                     name: "sachin panchal",
        //                     dpUrl: "",
        //                   ),
        //                 ),
        //               );
        //             },
        //           );
        //         }),
        //       ),
        //     ),
        //   ),
        // ),
      ),
    );
  }
}
