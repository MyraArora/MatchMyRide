// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:matchmyride/screens/student/donate%20screen/donate%20proceed%20screen/donate_proceed_screen.dart';
// import 'package:matchmyride/widgets/auth_button.dart';
// import 'package:matchmyride/widgets/donation_tile.dart';
// import 'package:matchmyride/widgets/rectangular_textfield.dart';

// import '../../../constant.dart';
// import '../navigation screen/navigation_screen.dart';




// class DonateScreen extends StatefulWidget {
//   const DonateScreen({super.key});

//   @override
//   State<DonateScreen> createState() => _DonateScreenState();
// }

// class _DonateScreenState extends State<DonateScreen> {
//   final TextEditingController amountController = TextEditingController();
//   int? selectedTileAmount;
//   bool btnStatus = false;
//   @override
//   Widget build(BuildContext context) {
//     return PopScope(
//       canPop: false,
//       onPopInvokedWithResult: (bool didPop, Object? result) {
//         if (didPop) {
//           return;
//         }
//         Navigator.pushAndRemoveUntil(context,
//             MaterialPageRoute(builder: (context)=> const NavigationScreen())
//             , (route)=> false);
//       },
//       child: Scaffold(
//         appBar: AppBar(
//           automaticallyImplyLeading: false,
//           titleSpacing: 15,
//           centerTitle: true,
//           title: const Text(
//             'Donate Now',
//           ),
//         ),
//         bottomNavigationBar: Padding(
//           padding: const EdgeInsets.all(10),
//           child: authButton(
//             width: queryWidth,
//             buttonText: "Continue",
//             onPressed: btnStatus ? (){
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context)=> DonateProceedScreen(
//                     amount: selectedTileAmount == null ? amountController.text : selectedTileAmount.toString(),
//                   ),
//                 ),
//               );
//             } : null,
//           ),
//         ),
//         body: SafeArea(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.fromLTRB(10, 25, 10, 10),
//             physics: const BouncingScrollPhysics(),
//             child: Column(
//               children: [
//                 //donation tile 500
//                 donationTile(
//                   amount: 500,
//                   backgroundColor: selectedTileAmount == 500 ? canvasColor.withOpacity(0.3) : Colors.transparent,
//                   borderColor: selectedTileAmount == 500 ? primaryColor : black,
//                   onTap: (){
//                     setState(() {
//                       selectedTileAmount = 500;
//                       btnStatus = true;
//                       amountController.clear();
//                     });
//                   },
//                 ),

//                 //donation tile 1000
//                 donationTile(
//                   amount: 1000,
//                   backgroundColor: selectedTileAmount == 1000 ? canvasColor.withOpacity(0.3) : Colors.transparent,
//                   borderColor: selectedTileAmount == 1000 ? primaryColor : black,
//                   onTap: (){
//                     setState(() {
//                       selectedTileAmount = 1000;
//                       btnStatus = true;
//                       amountController.clear();
//                     });
//                   },
//                 ),

//                 //donation tile 1500
//                 donationTile(
//                   amount: 1500,
//                   backgroundColor: selectedTileAmount == 1500 ? canvasColor.withOpacity(0.3) : Colors.transparent,
//                   borderColor: selectedTileAmount == 1500 ? primaryColor : black,
//                   onTap: (){
//                     setState(() {
//                       selectedTileAmount = 1500;
//                       btnStatus = true;
//                       amountController.clear();
//                     });
//                   },
//                 ),

//                 //donation tile 2000
//                 donationTile(
//                   amount: 2000,
//                   backgroundColor: selectedTileAmount == 2000 ? canvasColor.withOpacity(0.3) : Colors.transparent,
//                   borderColor: selectedTileAmount == 2000 ? primaryColor : black,
//                   onTap: (){
//                     setState(() {
//                       selectedTileAmount = 2000;
//                       btnStatus = true;
//                       amountController.clear();
//                     });
//                   },
//                 ),

//                 //donation tile 2500
//                 donationTile(
//                   amount: 2500,
//                   backgroundColor: selectedTileAmount == 2500 ? canvasColor.withOpacity(0.3).withOpacity(0.3) : Colors.transparent,
//                   borderColor: selectedTileAmount == 2500 ? primaryColor : black,
//                   onTap: (){
//                     setState(() {
//                       selectedTileAmount = 2500;
//                       btnStatus = true;
//                       amountController.clear();
//                     });
//                   },
//                 ),

//                 //divider
//                 Stack(
//                   alignment: Alignment.center,
//                   children: [
//                     const Divider(
//                       color: primaryColor,
//                     ),

//                     //or text
//                     Container(
//                       color: scaffoldBackgroundColor,
//                       height: 25,
//                       width: 30,
//                       child: const Center(
//                         child: Text(
//                           "Or",
//                           style: TextStyle(
//                             color: black,
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),

//                 //space
//                 gap25,

//                 ///-----------------textfield---------------------///
//                 rectangularTextField(
//                   label: "Enter your amount",
//                   controller: amountController,
//                   prefixIcon: const Icon(
//                     Icons.currency_rupee,
//                     size: 20,
//                     color: Colors.black,
//                   ),
//                   keyboardType: const TextInputType.numberWithOptions(),
//                   inputFormatters: [
//                     FilteringTextInputFormatter.allow(RegExp(r'(^-?\d*\.?\d*)'))
//                   ],
//                   onTap: (){
//                     setState(() {
//                       selectedTileAmount = null;
//                     });
//                   },
//                   onChanged: (v){
//                     setState(() {
//                       btnStatus = v.isNotEmpty ? true : false;
//                     });
//                   },
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
