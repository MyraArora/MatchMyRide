import 'package:flutter/material.dart';
import 'package:matchmyride/main.dart';
import 'package:matchmyride/models/publish_model.dart';
import 'package:matchmyride/providers/friend_chat_provider.dart';
import 'package:matchmyride/providers/ride_provider.dart';
import 'package:matchmyride/screens/carpooling/cp%20inbox%20screen/chats_proceed_screen.dart';
import 'package:matchmyride/widgets/car_owner_tile.dart';
import 'package:matchmyride/widgets/common_app_bar.dart';
import 'package:matchmyride/widgets/information_dialogue.dart';
import 'package:matchmyride/widgets/loading_dialogue.dart';
import 'package:matchmyride/widgets/pay_in_cash_tile.dart';
import 'package:matchmyride/widgets/ride_location_details_widget.dart';
import 'package:matchmyride/widgets/shared_preferance.dart';
import 'package:matchmyride/widgets/user_profile.dart';
import 'package:provider/provider.dart';
import '../../../../constant.dart';

class RidePlanScreen extends StatefulWidget {
  const RidePlanScreen({super.key, required this.model, required this.status});
  final PublishModel model;
  final String status;
  @override
  State<RidePlanScreen> createState() => _RidePlanScreenState();
}

class _RidePlanScreenState extends State<RidePlanScreen> {
  @override
  void initState() {
    super.initState();
    if (widget.model.requestPerson != "") {
      Provider.of<RideProvider>(context, listen: false)
          .mGetUserProfile(number: widget.model.requestPerson!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<RideProvider, FriendChatProvider>(
      builder: (context, value, fcp, child) => Scaffold(
        appBar: commonAppBar(
          title: "Ride Plan",
        ),
        body: SafeArea(
          child: Scrollbar(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(10, 15, 10, 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //date
                  Text(
                    readTimestamp(widget.model.date!),
                    style: const TextStyle(
                      color: black,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  //space
                  gap10,

                  ///ride location details
                  rideLocationDetailsWidget(
                    fromTime: widget.model.chooseTime!,
                    toTime: widget.model.leftTime!,
                    fromAddress: widget.model.pickFrom!,
                    toAddress: widget.model.dropOff!,
                  ),

                  //space
                  gap25,

                  //pay in cash
                  payInCashTile(
                    seats: widget.model.totalPerson!,
                    amount: widget.model.amount!.toDouble(),
                  ),

                  //space
                  gap25,

                  //car owner details
                  carOwnerTile(
                    name: widget.model.name!,
                    carName: widget.model.convenceName!,
                    imageUrl: widget.model.profile!,
                    mobileNumber: widget.model.number!,
                  ),

                  //space
                  gap25,
                  widget.status != "Booking"
                      ? const SizedBox()
                      : widget.model.status == "Approved"
                          ? Text(
                              "Your request has been approved. You may now chat with ${widget.model.name}. Please check your inbox for further details. Thank you!",
                              style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green),
                            )
                          : const Text(
                              "Your request is currently under review. Once approved, you will be able to chat with the carpooling user. Thank you for your patience.",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: red,
                              ),
                            ),
                  widget.status == "Booking"
                      ? const SizedBox()
                      : value.userProfile != null &&
                              widget.model.requestPerson != ""
                          ? const Text(
                              "User Profile",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            )
                          : const SizedBox(),
                  widget.status == "Booking"
                      ? const SizedBox()
                      : value.userProfile != null &&
                              widget.model.requestPerson != ""
                          ? gap10
                          : const SizedBox(),
                  widget.status == "Booking"
                      ? const SizedBox()
                      : value.userProfile != null &&
                              widget.model.requestPerson != ""
                          ? userProfile(
                              name: value.userProfile!.name!,
                              number: value.userProfile!.number!,
                              imageUrl: value.userProfile!.profile!)
                          : const SizedBox(),
                  widget.status == "Booking"
                      ? const SizedBox()
                      : value.userProfile != null &&
                              widget.model.requestPerson != ""
                          ? gap25
                          : const SizedBox(),

                  //cancel tile
                  widget.status == "Booking"
                      ? const SizedBox()
                      : widget.model.requestPerson == ""
                          ? const SizedBox()
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                MaterialButton(
                                  height: 45,
                                  minWidth: 150,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10)),
                                  color: primaryColor,
                                  onPressed: () async {
                                    String? number =
                                        Shared.pref.getString("number");
                                    showDialog(
                                      context: navigatorKey.currentContext!,
                                      builder: (context) => loadingDialogue(),
                                    );
                                    await value.mApprovedRide(
                                        id: widget.model.id!);
                                    await fcp.mCheckChat();
                                    if (fcp.professorFriendChatModel.isEmpty) {
                                      await fcp.mSetSession(
                                          trainerModel: value.userProfile!);
                                      await fcp.mCheckChat();
                                      Navigator.pop(
                                          navigatorKey.currentContext!);
                                      Navigator.pop(
                                          navigatorKey.currentContext!);
                                      for (var i = 0;
                                          i <
                                              fcp.professorFriendChatModel
                                                  .length;
                                          i++) {
                                        if (fcp.professorFriendChatModel[i]
                                            .userList!
                                            .any((element) =>
                                                element ==
                                                widget.model.requestPerson!)) {
                                          fcp.mUpdateChatProfile(
                                              chatProfile: fcp
                                                  .professorFriendChatModel[i]);
                                          Navigator.push(
                                              navigatorKey.currentContext!,
                                              MaterialPageRoute(
                                                  builder: (_) => ChatsProceedScreen(
                                                      title: number !=
                                                              fcp
                                                                  .professorFriendChatModel[
                                                                      i]
                                                                  .user1Number
                                                          ? "${fcp.professorFriendChatModel[i].user1Name}"
                                                          : "${fcp.professorFriendChatModel[i].userName}",
                                                      dp: number !=
                                                              fcp
                                                                  .professorFriendChatModel[
                                                                      i]
                                                                  .user1Number
                                                          ? NetworkImage(fcp
                                                              .professorFriendChatModel[
                                                                  i]
                                                              .user1Image!)
                                                          : NetworkImage(fcp
                                                              .professorFriendChatModel[
                                                                  i]
                                                              .userImage!),
                                                      id: fcp
                                                          .professorFriendChatModel[
                                                              i]
                                                          .id!)));
                                        }
                                      }
                                      ScaffoldMessenger.of(
                                              navigatorKey.currentContext!)
                                          .showSnackBar(
                                        const SnackBar(
                                          backgroundColor: Colors.green,
                                          content: Text(
                                            'User Add in Chat Successfully',
                                            style: TextStyle(
                                              color: white,
                                            ),
                                          ),
                                        ),
                                      );
                                    } else if (fcp.professorFriendChatModel.any(
                                        (element) => element.userList!.any(
                                            (element1) =>
                                                element1 ==
                                                value.userProfile!.number))) {
                                      Navigator.pop(
                                          navigatorKey.currentContext!);
                                      Navigator.pop(
                                          navigatorKey.currentContext!);
                                      for (var i = 0;
                                          i <
                                              fcp.professorFriendChatModel
                                                  .length;
                                          i++) {
                                        if (fcp.professorFriendChatModel[i]
                                            .userList!
                                            .any((element) =>
                                                element ==
                                                widget.model.requestPerson!)) {
                                          fcp.mUpdateChatProfile(
                                              chatProfile: fcp
                                                  .professorFriendChatModel[i]);
                                          Navigator.push(
                                              navigatorKey.currentContext!,
                                              MaterialPageRoute(
                                                  builder: (_) => ChatsProceedScreen(
                                                      title: number !=
                                                              fcp
                                                                  .professorFriendChatModel[
                                                                      i]
                                                                  .user1Number
                                                          ? "${fcp.professorFriendChatModel[i].user1Name}"
                                                          : "${fcp.professorFriendChatModel[i].userName}",
                                                      dp: number !=
                                                              fcp
                                                                  .professorFriendChatModel[
                                                                      i]
                                                                  .user1Number
                                                          ? NetworkImage(fcp
                                                              .professorFriendChatModel[
                                                                  i]
                                                              .user1Image!)
                                                          : NetworkImage(fcp
                                                              .professorFriendChatModel[
                                                                  i]
                                                              .userImage!),
                                                      id: fcp
                                                          .professorFriendChatModel[
                                                              i]
                                                          .id!)));
                                        }
                                      }

                                      ScaffoldMessenger.of(
                                              navigatorKey.currentContext!)
                                          .showSnackBar(
                                        const SnackBar(
                                          backgroundColor: Colors.red,
                                          content: Text(
                                            'User already Add in your Chat',
                                            style: TextStyle(
                                              color: white,
                                            ),
                                          ),
                                        ),
                                      );
                                    } else {
                                      await fcp.mSetSession(
                                          trainerModel: value.userProfile!);
                                      await fcp.mCheckChat();
                                      Navigator.pop(
                                          navigatorKey.currentContext!);
                                      Navigator.pop(
                                          navigatorKey.currentContext!);
                                      for (var i = 0;
                                          i <
                                              fcp.professorFriendChatModel
                                                  .length;
                                          i++) {
                                        if (fcp.professorFriendChatModel[i]
                                            .userList!
                                            .any((element) =>
                                                element ==
                                                widget.model.requestPerson!)) {
                                          fcp.mUpdateChatProfile(
                                              chatProfile: fcp
                                                  .professorFriendChatModel[i]);
                                          Navigator.push(
                                              navigatorKey.currentContext!,
                                              MaterialPageRoute(
                                                  builder: (_) => ChatsProceedScreen(
                                                      title: number !=
                                                              fcp
                                                                  .professorFriendChatModel[
                                                                      i]
                                                                  .user1Number
                                                          ? "${fcp.professorFriendChatModel[i].user1Name}"
                                                          : "${fcp.professorFriendChatModel[i].userName}",
                                                      dp: number !=
                                                              fcp
                                                                  .professorFriendChatModel[
                                                                      i]
                                                                  .user1Number
                                                          ? NetworkImage(fcp
                                                              .professorFriendChatModel[
                                                                  i]
                                                              .user1Image!)
                                                          : NetworkImage(fcp
                                                              .professorFriendChatModel[
                                                                  i]
                                                              .userImage!),
                                                      id: fcp
                                                          .professorFriendChatModel[
                                                              i]
                                                          .id!)));
                                        }
                                      }

                                      ScaffoldMessenger.of(
                                              navigatorKey.currentContext!)
                                          .showSnackBar(
                                        const SnackBar(
                                          backgroundColor: Colors.green,
                                          content: Text(
                                            'User Add in Chat Successfully',
                                            style: TextStyle(
                                              color: white,
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                  },
                                  child: const Text(
                                    "Accept",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: white,
                                    ),
                                  ),
                                ),
                                MaterialButton(
                                  height: 45,
                                  minWidth: 150,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10)),
                                  color: red,
                                  onPressed: () async {
                                    showDialog(
                                      context: navigatorKey.currentContext!,
                                      builder: (context) => loadingDialogue(),
                                    );
                                    await value.mRejectedRide(
                                        id: widget.model.id!);
                                    Navigator.pop(navigatorKey.currentContext!);
                                    showDialog(
                                      context: navigatorKey.currentContext!,
                                      builder: (context) => informationDialogue(
                                        text:
                                            "Your request for reject have been successfully submitted.",
                                        onTapOk: () {
                                          Navigator.pop(
                                              navigatorKey.currentContext!);
                                          Navigator.pop(
                                              navigatorKey.currentContext!);
                                        },
                                      ),
                                    );
                                  },
                                  child: const Text(
                                    "Reject",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: white,
                                    ),
                                  ),
                                ),
                              ],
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
