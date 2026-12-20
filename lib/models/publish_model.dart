import 'dart:collection';

import 'package:cloud_firestore/cloud_firestore.dart';

class PublishModel {
  String? number;
  String? name;
  String? profile;
  String? gender;
  String? pickFrom;
  String? dropOff;
  String? chooseTime;
  String? leftTime;
  String? status;
  String? convenceName;
  String? requestPerson;
  int? amount;
  String? id;
  String? description;
  int? date;
  int? totalPerson;
  int? timestamp;
  GeoPoint? geoPointPickOff;
  GeoPoint? geoPointDropOff;
  String? pickCity;
  String? dropCity;

  PublishModel({
    this.number,
    this.name,
    this.profile,
    this.gender,
    this.pickFrom,
    this.dropOff,
    this.chooseTime,
    this.leftTime,
    this.status,
    this.convenceName,
    this.requestPerson,
    this.amount,
    this.id,
    this.description,
    this.date,
    this.totalPerson,
    this.timestamp,
    this.geoPointPickOff,
    this.geoPointDropOff,
    this.pickCity,
    this.dropCity,
  });

  factory PublishModel.fromJson(Map<String, dynamic> parsedJson) {
    return PublishModel(
      number: parsedJson["number"],
      name: parsedJson["name"],
      profile: parsedJson["profile"],
      gender: parsedJson["gender"],
      pickFrom: parsedJson["pickFrom"],
      dropOff: parsedJson["dropOff"],
      chooseTime: parsedJson["chooseTime"],
      leftTime: parsedJson["leftTime"],
      status: parsedJson["status"],
      convenceName: parsedJson["convenceName"],
      requestPerson: parsedJson["requestPerson"],
      amount: parsedJson["amount"],
      id: parsedJson["id"],
      description: parsedJson["description"],
      date: parsedJson["date"],
      totalPerson: parsedJson["totalPerson"],
      timestamp: parsedJson["timestamp"],
      geoPointPickOff: parsedJson["geoPointPickOff"],
      geoPointDropOff: parsedJson["geoPointDropOff"],
      pickCity: parsedJson["pickCity"],
      dropCity: parsedJson["dropCity"],
    );
  }

  Map<String, dynamic> toMap() {
    Map<String, dynamic> map = HashMap<String, dynamic>();
    map["number"] = number;
    map["name"] = name;
    map["profile"] = profile;
    map["gender"] = gender;
    map["pickFrom"] = pickFrom;
    map["dropOff"] = dropOff;
    map["chooseTime"] = chooseTime;
    map["leftTime"] = leftTime;
    map["status"] = status;
    map["convenceName"] = convenceName;
    map["requestPerson"] = requestPerson;
    map["amount"] = amount;
    map["id"] = id;
    map["description"] = description;
    map["date"] = date;
    map["totalPerson"] = totalPerson;
    map["timestamp"] = timestamp;
    map["geoPointPickOff"] = geoPointPickOff;
    map["geoPointDropOff"] = geoPointDropOff;
    map["pickCity"] = pickCity;
    map["dropCity"] = dropCity;
    return map;
  }
}
