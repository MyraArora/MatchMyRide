import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:matchmyride/models/AnswerModel.dart';
import 'package:matchmyride/providers/friend_chat_provider.dart';
import 'package:matchmyride/providers/validation_provider.dart';
import 'package:provider/provider.dart';
import 'package:remixicon/remixicon.dart';
import '../../../constant.dart';
import 'ChatInputScreen.dart';

class ChatsProceedScreen extends StatefulWidget {
  final String title;
  final NetworkImage dp;
  final String id;
  const ChatsProceedScreen(
      {super.key, required this.title, required this.dp, required this.id});

  @override
  State<ChatsProceedScreen> createState() => _ChatsProceedScreenState();
}

class _ChatsProceedScreenState extends State<ChatsProceedScreen> {
  TextEditingController message = TextEditingController();

  @override
  void initState() {
    super.initState();
    Provider.of<FriendChatProvider>(context, listen: false)
        .mGetAnswer(id: widget.id);
    Provider.of<FriendChatProvider>(context, listen: false)
        .mUpdateMessageInProfileActive();
    Provider.of<FriendChatProvider>(context, listen: false)
        .mStreamChatProfile(id: widget.id);
    Provider.of<FriendChatProvider>(context, listen: false).mGetUserForChat();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<FriendChatProvider, ValidationProvider>(
      builder: (context, value, vp, child) => PopScope(
        canPop: false,
        onPopInvoked: (bool didPop) {
          if (didPop) {
            return;
          }
          value.mUpdateMessageInProfileUnActive();
        },
        child: Scaffold(
          appBar: AppBar(
            titleSpacing: 10,
            centerTitle: false,
            leading: GestureDetector(
              onTap: () {
                value.mUpdateMessageInProfileUnActive();
                Navigator.pop(context);
              },
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Remix.arrow_left_s_line,
                    size: 20,
                    color: white,
                  ),
                  CircleAvatar(
                    radius: 15,
                    backgroundColor: white.withOpacity(0.3),
                    backgroundImage: widget.dp,
                  ),
                ],
              ),
            ),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: const TextStyle(
                    color: white,
                    fontSize: 16,
                  ),
                ),
                Text(
                  value.chatProfile!.user1Number == vp.userModel!.number
                      ? value.chatProfile!.userActive == true
                          ? "Online"
                          : "Last Online : ${readTimestamp(value.chatProfile!.userTimestamp!)}"
                      : value.chatProfile!.user1Active == true
                          ? "Online"
                          : "Last Online : ${readTimestamp(value.chatProfile!.user1Timestamp!)}",
                  style: const TextStyle(
                      color: Colors.white38,
                      fontSize: 12,
                      fontWeight: FontWeight.normal),
                ),
              ],
            ),
          ),
          bottomNavigationBar: Container(
              padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom),
              child: ChatInputField(
                  message: message,
                  press: () async {
                    if (message.text.isNotEmpty) {
                      await value.mAddAnswer(
                          questionid: widget.id,
                          message: message.text,
                          context: context);
                      message.clear();
                    }
                  })),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(15, 15, 15, 0),
              child: SizedBox(
                height: queryHeight,
                child: StreamBuilder<QuerySnapshot>(
                    stream: value.answerStream,
                    builder: (context, snapshot) {
                      if (snapshot.hasError) {
                        return Text(snapshot.error.toString());
                      }
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const SizedBox(
                            // height: MediaQuery.of(context).size.height,
                            // width: MediaQuery.of(context).size.width,
                            child: Center(
                                child: SizedBox(
                                    height: 30,
                                    width: 30,
                                    child: CircularProgressIndicator())));
                      }
                      if (!snapshot.hasData) {
                        return SizedBox(
                          height: MediaQuery.of(context).size.height * 0.7,
                          width: MediaQuery.of(context).size.width,
                          child: const Center(
                              child: Text(
                            "No Chat",
                            style: TextStyle(color: Colors.black),
                          )),
                        );
                      }

                      value.allAnswer = snapshot.data!.docs
                          .map((e) => AnswerModel.fromJson(
                              e.data() as Map<String, dynamic>))
                          .toList();
                      return value.allAnswer.isEmpty
                          ? SizedBox(
                              height: MediaQuery.of(context).size.height * 0.7,
                              width: MediaQuery.of(context).size.width,
                              child: const Center(
                                  child: Text(
                                "No Chat",
                                style: TextStyle(color: Colors.black),
                              )),
                            )
                          : ListView.builder(
                              itemCount: value.allAnswer.length,
                              // shrinkWrap: true,
                              scrollDirection: Axis.vertical,
                              reverse: true,
                              // physics: NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                return InkWell(
                                  onTap: () async {},
                                  child: Column(
                                      crossAxisAlignment:
                                          vp.userModel!.number ==
                                                  value.allAnswer[index].number
                                              ? CrossAxisAlignment.end
                                              : CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 15, vertical: 7),
                                          decoration: BoxDecoration(
                                              color: vp.userModel!.number ==
                                                      value.allAnswer[index]
                                                          .number
                                                  ? Colors.grey
                                                  : primaryColor,
                                              borderRadius:
                                                  BorderRadius.circular(20)),
                                          child: Text(
                                            "${value.allAnswer[index].message}",
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: vp.userModel!.number ==
                                                      value.allAnswer[index]
                                                          .number
                                                  ? Colors.black
                                                  : Colors.white,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 5,
                                        ),
                                        Text(
                                          readTimestampAnswer(value
                                              .allAnswer[index].timestamp!),
                                          style: const TextStyle(
                                            color: Colors.grey,
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 10,
                                        ),
                                      ]),
                                );
                              });
                    }),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

String readTimestampAnswer(int timestamp) {
  DateTime datetime = DateTime.fromMillisecondsSinceEpoch(timestamp);
  String finaldate = DateFormat.yMd().add_jm().format(datetime);
  return finaldate;
}
