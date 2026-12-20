import 'dart:collection';

class FriendChatModel {
  int? timestamp;
  String? lastMessage;
  String? user1Number;
  String? userNumber;
  String? user1Name;
  String? userName;
  String? id;
  String? user1Image;
  String? userImage;
  List<dynamic>? userList;
  bool? user1Active;
  bool? userActive;
  int? userCount;
  int? user1Count;
  int? userTimestamp;
  int? user1Timestamp;

  FriendChatModel({
    this.timestamp,
    this.lastMessage,
    this.user1Number,
    this.userNumber,
    this.user1Name,
    this.userName,
    this.id,
    this.user1Image,
    this.userImage,
    this.userList,
    this.user1Active,
    this.userActive,
    this.userCount,
    this.user1Count,
    this.userTimestamp,
    this.user1Timestamp,
  });

  factory FriendChatModel.fromjson(Map<String, dynamic> parsedJson) {
    return FriendChatModel(
      timestamp: parsedJson["timestamp"],
      lastMessage: parsedJson["lastMessage"],
      user1Number: parsedJson["user1Number"],
      userNumber: parsedJson["userNumber"],
      user1Name: parsedJson["user1Name"],
      userName: parsedJson["userName"],
      id: parsedJson["id"],
      user1Image: parsedJson["user1Image"],
      userImage: parsedJson["userImage"],
      userList: parsedJson["userList"],
      user1Active: parsedJson["user1Active"],
      userActive: parsedJson["userActive"],
      userCount: parsedJson["userCount"],
      user1Count: parsedJson["user1Count"],
      userTimestamp: parsedJson["userTimestamp"],
      user1Timestamp: parsedJson["user1Timestamp"],
    );
  }

  Map<String, dynamic> UpdateChat() {
    Map<String, dynamic> map = HashMap<String, dynamic>();
    map["timestamp"] = timestamp;
    map["lastMessage"] = lastMessage;
    map["user1Number"] = user1Number;
    map["userNumber"] = userNumber;
    map["user1Name"] = user1Name;
    map["userName"] = userName;
    map["id"] = id;
    map["user1Image"] = user1Image;
    map["userImage"] = userImage;
    map["userList"] = userList;
    map["user1Active"] = user1Active;
    map["userActive"] = userActive;
    map["userCount"] = userCount;
    map["user1Count"] = user1Count;
    map["userTimestamp"] = userTimestamp;
    map["user1Timestamp"] = user1Timestamp;
    return map;
  }
}
