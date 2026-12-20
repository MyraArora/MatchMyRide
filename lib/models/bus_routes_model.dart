import 'dart:collection';

class BusRoutesModel {
  String? pickFrom;
  String? dropOff;
  String? timeFrom;
  String? timeTo;
  String? driverName;
  String? busNumber;
  String? schoolId;
  String? schoolName;
  String? id;
  double? distance;
  int? timestamp;

  BusRoutesModel({
    this.pickFrom,
    this.dropOff,
    this.timeFrom,
    this.timeTo,
    this.driverName,
    this.busNumber,
    this.schoolId,
    this.schoolName,
    this.id,
    this.distance,
    this.timestamp,
  });

  factory BusRoutesModel.fromJson(Map<String, dynamic> parsedJson) {
    return BusRoutesModel(
      pickFrom: parsedJson["pickFrom"],
      dropOff: parsedJson["dropOff"],
      timeFrom: parsedJson["timeFrom"],
      timeTo: parsedJson["timeTo"],
      driverName: parsedJson["driverName"],
      busNumber: parsedJson["busNumber"],
      schoolId: parsedJson["schoolId"],
      schoolName: parsedJson["schoolName"],
      id: parsedJson["id"],
      distance: parsedJson["distance"],
      timestamp: parsedJson["timestamp"],
    );
  }

  Map<String, dynamic> toMap() {
    Map<String, dynamic> map = HashMap<String, dynamic>();
    map["pickFrom"] = pickFrom;
    map["dropOff"] = dropOff;
    map["timeFrom"] = timeFrom;
    map["timeTo"] = timeTo;
    map["driverName"] = driverName;
    map["busNumber"] = busNumber;
    map["schoolName"] = schoolName;
    map["schoolId"] = schoolId;
    map["id"] = id;
    map["distance"] = distance; 
    map["timestamp"] = timestamp;
    return map;
  }
}
