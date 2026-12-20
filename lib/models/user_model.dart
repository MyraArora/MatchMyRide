import 'dart:collection';
import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  String? number;
  String? name;
  String? dateOfBirth;
  String? gender;
  String? profile;
  String? state;
  String? city;
  String? status;
  String? documentFront;
  String? documentBack;
  GeoPoint? geoPoint;
  bool? block;
  int? role;
  int? timestamp;
  String? token;
  String? schoolId;
  String? schoolName;
  String? recurring;

  UserModel({
    this.number,
    this.name,
    this.dateOfBirth,
    this.gender,
    this.profile,
    this.state,
    this.city,
    this.status,
    this.documentFront,
    this.documentBack,
    this.geoPoint,
    this.block,
    this.role,
    this.timestamp,
    this.token,
    this.schoolId,
    this.schoolName,
    this.recurring,
  });

  factory UserModel.fromJson(Map<String, dynamic> parsedJson) {
    return UserModel(
      number: parsedJson["number"],
      name: parsedJson["name"],
      dateOfBirth: parsedJson["dateOfBirth"],
      gender: parsedJson["gender"],
      profile: parsedJson["profile"],
      state: parsedJson["state"],
      city: parsedJson["city"],
      status: parsedJson["status"],
      documentFront: parsedJson["documentFront"],
      documentBack: parsedJson["documentBack"],
      geoPoint: parsedJson["geoPoint"],
      block: parsedJson["block"],
      role: parsedJson["role"],
      timestamp: parsedJson["timestamp"],
      token: parsedJson["token"],
      schoolId: parsedJson["schoolId"],
      schoolName: parsedJson["schoolName"],
      recurring: parsedJson["recurring"],
    );
  }

  Map<String, dynamic> toMap() {
    Map<String, dynamic> map = HashMap<String, dynamic>();
    map["number"] = number;
    map["name"] = name;
    map["dateOfBirth"] = dateOfBirth;
    map["gender"] = gender;
    map["profile"] = profile;
    map["state"] = state;
    map["city"] = city;
    map["status"] = status;
    map["documentFront"] = documentFront;
    map["documentBack"] = documentBack;
    map["geoPoint"] = geoPoint;
    map["block"] = block;
    map["role"] = role;
    map["timestamp"] = timestamp;
    map["schoolId"] = schoolId;
    map["schoolName"] = schoolName;
    map["recurring"] = recurring;
    return map;
  }

  Map<String, dynamic> toUpdateMap() {
    Map<String, dynamic> map = HashMap<String, dynamic>();
    map["name"] = name;
    map["dateOfBirth"] = dateOfBirth;
    map["gender"] = gender;
    map["profile"] = profile;
    map["state"] = state;
    map["city"] = city;
    map["recurring"] = recurring;
    map["role"] = role;
    map["schoolId"] = schoolId;
    map["schoolName"] = schoolName;
    return map;
  }
}
