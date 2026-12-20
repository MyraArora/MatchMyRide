import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:googleapis_auth/auth_io.dart' as auth;

class SendPushNotification {
  static Future<String> getAccessToken() async {
    final List<String> scopes = [
      "https://www.googleapis.com/auth/userinfo.email",
      "https://www.googleapis.com/auth/firebase.database",
      "https://www.googleapis.com/auth/firebase.messaging",
    ];

    // Obtain the access token using the service account credentials
    final auth.AccessCredentials credentials = await auth
        .obtainAccessCredentialsViaServiceAccount(
          auth.ServiceAccountCredentials.fromJson(serviceAccountJson),
          scopes,
          http.Client(),
        );

    // Return the access token
    return credentials.accessToken.data;
  }

  static Future<void> sendNotificationToSelectedDriver(
    String deviceToken,
    BuildContext context,
    String title,
    String body,
  ) async {
    // Get the access token
    final String serverAccessTokenKey = await getAccessToken();

    const String endpointFirebaseCloudMessaging =
        "https://fcm.googleapis.com/v1/projects/matchmyride-c0f4c/messages:send";

    final Map<String, dynamic> message = {
      "message": {
        "token": deviceToken,
        "notification": {"title": title, "body": body},
        "data": {"key1": title, "key2": body},
      },
    };

    final http.Response response = await http.post(
      Uri.parse(endpointFirebaseCloudMessaging),
      headers: <String, String>{
        "Content-Type": 'application/json',
        "Authorization": "Bearer $serverAccessTokenKey",
      },
      body: jsonEncode(message),
    );

    if (response.statusCode == 200) {
      debugPrint("Notification sent successfully");
    } else {
      debugPrint(
        "Notification not sent, error = ${response.statusCode}, body = ${response.body}",
      );
    }
  }
}
