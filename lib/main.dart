
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:matchmyride/firebase_options.dart';
import 'package:matchmyride/providers/friend_chat_provider.dart';
import 'package:matchmyride/providers/notification_provider.dart';
import 'package:matchmyride/providers/ride_provider.dart';
import 'package:matchmyride/providers/validation_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'constant.dart';
import 'screens/splash screen/splash_screen.dart';
import 'widgets/keys.dart';
import 'widgets/shared_preferance.dart';

Future<void> backgroundHandler(RemoteMessage message) async {}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // await setupFlutterNotifications();
  // await Permission.notification.isDenied.then((value) async {
  //   if (value) {
  //     await Permission.notification.request();
  //   }
  // });
  // FirebaseMessaging.onBackgroundMessage(backgroundHandler);
  Shared.pref = await SharedPreferences.getInstance();
  runApp(const MyApp());
}

final navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // @override
  // void initState() {
  //   super.initState();
  //     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
  //     showFlutterNotification(message);
  //   });

  //   // Handle when the app is opened from a notification
  //   FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
  //     // navigatorKey.currentState?.push(
  //     //   MaterialPageRoute(
  //     //     builder: (context) => const NotificationScreen(), /// Replace with your default screen
  //     //   ),
  //     // );
  //   });

  //   // Handle the notification when the app is opened from a terminated state
  //   FirebaseMessaging.instance.getInitialMessage().then((RemoteMessage? message) {
  //     if (message != null) {
  //       // navigatorKey.currentState?.push(
  //       //   MaterialPageRoute(
  //       //     builder: (context) => const NotificationScreen(), /// Replace with your default screen
  //       //   ),
  //       // );
  //     }
  //   });
  // }
  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ValidationProvider()),
        ChangeNotifierProvider(create: (_) => NotificationProvider()),
        ChangeNotifierProvider(create: (_) => RideProvider()),
        ChangeNotifierProvider(create: (_) => FriendChatProvider()),
      ],
      child: MaterialApp(
        theme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.light,
          primaryColor: primaryColor,
          canvasColor: canvasColor,
          scaffoldBackgroundColor: scaffoldBackgroundColor,
          progressIndicatorTheme: const ProgressIndicatorThemeData(
            color: primaryColor,
          ),
          appBarTheme: const AppBarTheme(
            color: primaryColor,
            surfaceTintColor: Colors.transparent,
            titleSpacing: 0,
            iconTheme: IconThemeData(
              size: 25,
              color: white,
            ),
            titleTextStyle: TextStyle(
              color: white,
              fontSize: 17,
            ),
            elevation: 1,
          ),
          textSelectionTheme: TextSelectionThemeData(
            selectionColor: primaryColor.withOpacity(0.3),
            selectionHandleColor: primaryColor,
          ),
          scrollbarTheme: const ScrollbarThemeData(
            trackVisibility: WidgetStatePropertyAll(false),
            thumbVisibility: WidgetStatePropertyAll(false),
            thickness: WidgetStatePropertyAll(2),
            thumbColor: WidgetStatePropertyAll(primaryColor),
            trackColor: WidgetStatePropertyAll(black),
            trackBorderColor: WidgetStatePropertyAll(canvasColor),
            radius: Radius.circular(0),
          ),
          highlightColor: primaryColor.withOpacity(0.8),
          splashColor: primaryColor.withOpacity(0.8),
          hoverColor: primaryColor.withOpacity(0.8),
          iconButtonTheme: IconButtonThemeData(
            style: IconButton.styleFrom(
              highlightColor: primaryColor.withOpacity(0.1),
            ),
          ),
          textButtonTheme: TextButtonThemeData(
            style: IconButton.styleFrom(
              highlightColor: primaryColor.withOpacity(0.1),
              hoverColor: primaryColor.withOpacity(0.1),
            ),
          ),
        ),
        builder: (context, child) {
          return MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: const TextScaler.linear(1.0)),
            child: child!,
          );
        },
        title: brandName,
        debugShowCheckedModeBanner: false,
        scaffoldMessengerKey: Keys.scaffoldMessengerKey,
        navigatorKey: navigatorKey,
        home: const SplashScreen(),
      ),
    );
  }
}

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

Future<void> setupFlutterNotifications() async {
  const AndroidInitializationSettings initializationSettingsAndroid =
      AndroidInitializationSettings('@mipmap/ic_launcher');

  const InitializationSettings initializationSettings = InitializationSettings(
    android: initializationSettingsAndroid,
  );

  await flutterLocalNotificationsPlugin.initialize(
    initializationSettings,
    onDidReceiveNotificationResponse:
        (NotificationResponse notificationResponse) {
      // Handle the notification tap here
      // navigatorKey.currentState?.push(
      //   MaterialPageRoute(
      //     builder: (context) => const NotificationScreen(), /// Replace with your default screen
      //   ),
      // );
    },
  );
}

void showFlutterNotification(RemoteMessage message) {
  RemoteNotification? notification = message.notification;
  AndroidNotification? android = message.notification?.android;
  if (notification != null && android != null) {
    flutterLocalNotificationsPlugin.show(
      notification.hashCode,
      notification.title,
      notification.body,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'high_importance_channel',
          'High Importance Notifications',
          importance: Importance.max,
          priority: Priority.high,
        ),
      ),
      payload: 'default',
    );
  }
}
