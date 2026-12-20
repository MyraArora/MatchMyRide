import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:matchmyride/models/FriendChatModel.dart';
import 'package:matchmyride/providers/friend_chat_provider.dart';
import 'package:matchmyride/providers/validation_provider.dart';
import 'package:matchmyride/screens/carpooling/cp%20inbox%20screen/chats_proceed_screen.dart';
import 'package:matchmyride/screens/carpooling/cp%20navigation%20screen/cp_navigation_screen.dart';
import 'package:matchmyride/widgets/chats_tile.dart';
import 'package:provider/provider.dart';
import '../../../constant.dart';

class ChatsScreen extends StatefulWidget {
  const ChatsScreen({super.key});

  @override
  State<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends State<ChatsScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<FriendChatProvider>(context, listen: false).mGetChatList();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<FriendChatProvider, ValidationProvider>(
      builder: (context, value, vp, child) => PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool didPop, Object? result) {
          if (didPop) {
            return;
          }
          if (context.mounted) {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (context) => const CpNavigationScreen(),
              ),
              (route) => false,
            );
          }
        },
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            centerTitle: true,
            title: const Text("Inbox"),
          ),
          body: SafeArea(
            child: Scrollbar(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(15, 15, 15, 15),
                child: Column(
                  children: [
                    //space
                    gap15,

                    //list of recent chats
                    StreamBuilder<QuerySnapshot>(
                        stream: value.queryChat,
                        builder: (context, snapshot) {
                          if (snapshot.hasError) {
                            print(snapshot.error.toString());
                            return Text(snapshot.error.toString());
                          }
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return const SizedBox(
                                height: 30,
                                width: 30,
                                child: CircularProgressIndicator());
                          }
                          if (!snapshot.hasData) {
                            return const Text('No Data');
                          }
                          value.mupdateCustomer(snapshot.data!.docs
                              .map((e) => FriendChatModel.fromjson(
                                  e.data() as Map<String, dynamic>))
                              .toList());
                          return value.professorsChatsList.isEmpty
                              ? const SizedBox(
                                  height: 500,
                                  child: Center(child: Text("No Chat")))
                              : Column(
                                  children: List.generate(
                                      value.professorsChatsList.length,
                                      (index) {
                                    return chatsTile(
                                        backgroundImage: vp.userModel!.number !=
                                                value.professorsChatsList[index]
                                                    .user1Number
                                            ? NetworkImage(value
                                                .professorsChatsList[index]
                                                .user1Image!)
                                            : NetworkImage(value
                                                .professorsChatsList[index]
                                                .userImage!),
                                        title: vp.userModel!.number !=
                                                value.professorsChatsList[index]
                                                    .user1Number
                                            ? "${value.professorsChatsList[index].user1Name}"
                                            : "${value.professorsChatsList[index].userName}",
                                        subTitle: value
                                            .professorsChatsList[index]
                                            .lastMessage!,
                                        time: readTimestamp(value
                                            .professorsChatsList[index]
                                            .timestamp!),
                                        notificationNumber: vp
                                                    .userModel!.number !=
                                                value.professorsChatsList[index]
                                                    .user1Number
                                            ? value.professorsChatsList[index]
                                                .userCount!
                                            : value.professorsChatsList[index]
                                                .user1Count!,
                                        onTap: () async {
                                          value.mUpdateChatProfile(
                                              chatProfile: value
                                                  .professorsChatsList[index]);

                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (_) => ChatsProceedScreen(
                                                      title: vp.userModel!.number !=
                                                              value
                                                                  .professorsChatsList[
                                                                      index]
                                                                  .user1Number
                                                          ? "${value.professorsChatsList[index].user1Name}"
                                                          : "${value.professorsChatsList[index].userName}",
                                                      dp: vp.userModel!.number !=
                                                              value
                                                                  .professorsChatsList[
                                                                      index]
                                                                  .user1Number
                                                          ? NetworkImage(value
                                                              .professorsChatsList[
                                                                  index]
                                                              .user1Image!)
                                                          : NetworkImage(value.professorsChatsList[index].userImage!),
                                                      id: value.professorsChatsList[index].id!)));
                                        });
                                  }),
                                );
                        }),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
