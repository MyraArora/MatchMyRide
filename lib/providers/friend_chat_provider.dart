import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:matchmyride/main.dart';
import 'package:matchmyride/models/AnswerModel.dart';
import 'package:matchmyride/models/FriendChatModel.dart';
import 'package:matchmyride/models/user_model.dart';
import 'package:matchmyride/providers/send_push_notification.dart';
import 'package:matchmyride/providers/validation_provider.dart';
import 'package:matchmyride/widgets/shared_preferance.dart';
import 'package:provider/provider.dart';

class FriendChatProvider with ChangeNotifier {
  final firestore = FirebaseFirestore.instance;

  List<FriendChatModel> professorFriendChatModel = [];
  mCheckChat() async {
    List<FriendChatModel>? professorFriendChatModel = [];
    String? number = Shared.pref.getString("number");
    await firestore
        .collection("friendChat")
        .where("userList", arrayContains: number)
        .get()
        .then((value) => value.docs.forEach((element) {
              professorFriendChatModel
                  .add(FriendChatModel.fromjson(element.data()));
            }));
    this.professorFriendChatModel = professorFriendChatModel;
    notifyListeners();
  }

  mSetSession({
    required UserModel trainerModel,
  }) async {
    String? number = Shared.pref.getString("number");
    DocumentReference reference = firestore.collection("friendChat").doc();
    String id = reference.id;
    UserModel? userModel = Provider.of<ValidationProvider>(
            navigatorKey.currentContext!,
            listen: false)
        .userModel;
    FriendChatModel model = FriendChatModel(
      timestamp: DateTime.now().millisecondsSinceEpoch,
      lastMessage: "Start Chat",
      user1Number: trainerModel.number,
      userNumber: number,
      userName: userModel!.name,
      user1Name: trainerModel.name,
      id: id,
      user1Image: "${trainerModel.profile}",
      userImage: userModel.profile,
      userList: [number, trainerModel.number],
      user1Active: false,
      userActive: false,
      userCount: 0,
      user1Count: 0,
      userTimestamp: DateTime.now().millisecondsSinceEpoch,
      user1Timestamp: DateTime.now().millisecondsSinceEpoch,
    );
    await firestore.collection("friendChat").doc(id).set(model.UpdateChat());
    notifyListeners();
  }

  List<FriendChatModel> professorsChatsList = [];
  List<FriendChatModel> professorsChatsListSearh = [];
  Stream<QuerySnapshot>? queryChat;
  bool valueProfessor = false;
  mupdateCustomer(List<FriendChatModel> professorsChatsList) {
    this.professorsChatsList = professorsChatsList;
    professorsChatsListSearh = professorsChatsList;
    notifyListeners();
  }

  mSearchUserListByName({required String val}) {
    professorsChatsList = professorsChatsListSearh
        .where((element) =>
            element.user1Name!.toLowerCase().contains(val.toLowerCase()) ||
            element.userName!.toLowerCase().contains(val.toLowerCase()))
        .toList();
    notifyListeners();
  }

  mGetChatList() async {
    String? number = Shared.pref.getString("number");
    queryChat = firestore
        .collection("friendChat")
        .where("userList", arrayContains: number)
        .orderBy("timestamp", descending: true)
        .snapshots();
    valueProfessor = true;
    notifyListeners();
  }

  FriendChatModel? chatModel;
  mUpdateChatModel({required FriendChatModel chatModel}) {
    this.chatModel = chatModel;
    notifyListeners();
  }

  Stream<QuerySnapshot>? answerStream;
  List<AnswerModel> allAnswer = [];
  mGetAnswer({required String id}) async {
    answerStream = firestore
        .collection("friendChat")
        .doc(id)
        .collection("Answer")
        .orderBy("timestamp", descending: true)
        .snapshots();
    notifyListeners();
  }

  mAddAnswer(
      {required String questionid,
      required String message,
      required BuildContext context}) async {
    String? number = Shared.pref.getString("number");
    UserModel? loginModel =
        Provider.of<ValidationProvider>(context, listen: false).userModel;
    DocumentReference reference = firestore.collection("Answer").doc();
    String id = reference.id;
    AnswerModel answerModel = AnswerModel(
      number: loginModel!.number,
      id: id,
      name: loginModel.name,
      questionid: questionid,
      message: message,
      timestamp: DateTime.now().millisecondsSinceEpoch,
    );
    await firestore
        .collection("friendChat")
        .doc(questionid)
        .collection("Answer")
        .doc(id)
        .set(answerModel.AnswerToMap());
    if (chatProfile!.user1Number == number) {
      if (chatProfile!.userActive == false) {
        int i = chatProfile!.userCount! + 1;
        await firestore.collection("friendChat").doc(questionid).update({
          "userCount": i,
          "lastMessage": message,
          "timestamp": DateTime.now().millisecondsSinceEpoch,
        });
        await SendPushNotification.sendNotificationToSelectedDriver(
          userModelForChat!.token!,
          navigatorKey.currentContext!,
          "${chatProfile!.userName}",
          message,
        );
      } else {
        await firestore.collection("chat").doc(questionid).update({
          "lastMessage": message,
          "timestamp": DateTime.now().millisecondsSinceEpoch,
        });
      }
    } else {
      if (chatProfile!.user1Active == false) {
        int i = chatProfile!.user1Count! + 1;
        await firestore.collection("friendChat").doc(questionid).update({
          "user1Count": i,
          "lastMessage": message,
          "timestamp": DateTime.now().millisecondsSinceEpoch,
        });
        await SendPushNotification.sendNotificationToSelectedDriver(
          userModelForChat!.token!,
          navigatorKey.currentContext!,
          "${chatProfile!.userName}",
          message,
        );
      } else {
        await firestore.collection("friendChat").doc(questionid).update({
          "lastMessage": message,
          "timestamp": DateTime.now().millisecondsSinceEpoch,
        });
      }
    }
    notifyListeners();
  }

  FriendChatModel? chatProfile;
  mUpdateChatProfile({required FriendChatModel chatProfile}) async {
    this.chatProfile = chatProfile;
    notifyListeners();
  }

  mUpdateMessageInProfileActive() async {
    String? number = Shared.pref.getString("number");
    WriteBatch batch = firestore.batch();
    if (chatProfile!.user1Number == number) {
      batch.update(firestore.collection("friendChat").doc(chatProfile!.id), {
        "user1Count": 0,
        "user1Active": true,
      });
    } else {
      batch.update(firestore.collection("friendChat").doc(chatProfile!.id), {
        "userCount": 0,
        "userActive": true,
      });
    }
    batch.commit();
    notifyListeners();
  }

  mUpdateMessageInProfileUnActive() async {
    String? number = Shared.pref.getString("number");
    WriteBatch batch = firestore.batch();
    if (chatProfile!.user1Number == number) {
      batch.update(firestore.collection("friendChat").doc(chatProfile!.id), {
        "user1Count": 0,
        "user1Active": false,
        "user1Timestamp": DateTime.now().millisecondsSinceEpoch,
      });
    } else {
      batch.update(firestore.collection("friendChat").doc(chatProfile!.id), {
        "userCount": 0,
        "userActive": false,
        "userTimestamp": DateTime.now().millisecondsSinceEpoch,
      });
    }
    batch.commit();
    notifyListeners();
  }

  mStreamChatProfile({required String id}) {
    FriendChatModel? chatProfile;
    DocumentReference<Map<String, dynamic>> collectionReference =
        FirebaseFirestore.instance.collection('friendChat').doc(id);
    Stream<DocumentSnapshot<Map<String, dynamic>>> stream =
        collectionReference.snapshots();
    stream.listen((DocumentSnapshot<Map<String, dynamic>> snapshot) {
      chatProfile = FriendChatModel.fromjson(snapshot.data()!);
      this.chatProfile = chatProfile;
    });
    notifyListeners();
  }

  UserModel? userModelForChat;
  mGetUserForChat() async {
    UserModel? userModelForChat;
    String? number = Shared.pref.getString("number");
    if (chatProfile!.user1Number == number) {
      await firestore
          .collection("users")
          .doc(chatProfile!.userNumber)
          .get()
          .then(
              (value) => userModelForChat = UserModel.fromJson(value.data()!));
      this.userModelForChat = userModelForChat;
    } else {
      await firestore
          .collection("users")
          .doc(chatProfile!.user1Number)
          .get()
          .then(
              (value) => userModelForChat = UserModel.fromJson(value.data()!));
      this.userModelForChat = userModelForChat;
    }
    notifyListeners();
  }
}
