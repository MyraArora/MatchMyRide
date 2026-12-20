// import 'package:flutter/material.dart';
// import 'package:matchmyride/constant.dart';
// import 'package:remixicon/remixicon.dart';




// class CpChatsScreen extends StatefulWidget {
//   final String name;
//   final String dpUrl;
//   const CpChatsScreen({super.key, required this.name, required this.dpUrl});

//   @override
//   State<CpChatsScreen> createState() => _CpChatsScreenState();
// }

// class _CpChatsScreenState extends State<CpChatsScreen> {

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(
//           onPressed: (){Navigator.pop(context);},
//           icon: const Icon(
//             Remix.arrow_left_s_line,
//             size: 25,
//             color: white,
//           ),
//         ),
//         title: Row(
//           children: [
//             //user dp
//             CircleAvatar(
//               radius: 18,
//               backgroundColor: grey,
//               backgroundImage: defaultUser,
//               foregroundImage: widget.dpUrl.isNotEmpty ? NetworkImage(widget.dpUrl) : null,
//             ),

//             //space
//             const SizedBox(width: 10,),

//             //user name
//             Text(
//               capitalFirstLetter(widget.name),
//             ),
//           ],
//         ),
//       ),
//       body: DashChat(
//         currentUser: user,
//         messageOptions: const MessageOptions(
//           currentUserTextColor: white,
//         ),
//         inputOptions: const InputOptions(
//           cursorStyle: CursorStyle(
//             color: primaryColor,
//           ),
//           inputTextStyle: TextStyle(
//             color: black,
//           ),
//         ),
//         onSend: (ChatMessage m) {
//           setState(() {
//             messages.insert(0, m);
//           });
//         },
//         messages: messages,
//       ),
//     );
//   }
// }
