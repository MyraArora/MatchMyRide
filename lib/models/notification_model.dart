class NotificationModel {
  String? id;
  int? timestamp;
  String? title;
  String? subTitle;
  List<dynamic>? read;

  NotificationModel({
    this.id,
    this.timestamp,
    this.title,
    this.subTitle,
    this.read,
  });

  NotificationModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    timestamp = json['timestamp'];
    title = json['title'];
    subTitle = json['subTitle'];
    read = json["read"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['timestamp'] = timestamp;
    data['title'] = title;
    data['subTitle'] = subTitle;
    data["read"] = read;
    return data;
  }
}
