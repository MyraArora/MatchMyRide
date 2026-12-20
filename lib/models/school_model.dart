import 'dart:collection';

class SchoolModel {
  String? name;
  String? address;
  String? id;
  int? timestamp;

  SchoolModel({
    this.name,
    this.address,
    this.id,
    this.timestamp,
  });

  factory SchoolModel.fromJson(Map<String, dynamic> parsedJson) {
    return SchoolModel(
      name: parsedJson["name"],
      address: parsedJson["address"],
      id: parsedJson["id"],
      timestamp: parsedJson["timestamp"],
    );
  }

  Map<String, dynamic> toMap() {
    Map<String, dynamic> map = HashMap<String, dynamic>();
    map["name"] = name;
    map["address"] = address;
    map["id"] = id;
    map["timestamp"] = timestamp;
    return map;
  }
}
