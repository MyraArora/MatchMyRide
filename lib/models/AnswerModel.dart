import 'dart:collection';

class AnswerModel {
  String? number;
  String? name;
  String? id;
  String? questionid;
  String? message;
  int? timestamp;

  AnswerModel({
    this.number,
    this.id,
    this.name,
    this.message,
    this.questionid,
    this.timestamp,
  });

  factory AnswerModel.fromJson(Map<String, dynamic> parsedJson) {
    return AnswerModel(
      number: parsedJson["number"],
      id: parsedJson["id"],
      name: parsedJson["name"],
      questionid: parsedJson["questionid"],
      timestamp: parsedJson["timestamp"],
      message: parsedJson["message"],
    );
  }

  Map<String, dynamic> AnswerToMap() {
    Map<String, dynamic> map = HashMap<String, dynamic>();
    map["number"] = number;
    map["id"] = id;
    map["name"] = name;
    map["questionid"] = questionid;
    map["timestamp"] = timestamp;
    map["message"] = message;
    return map;
  }
}
