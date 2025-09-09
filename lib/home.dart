import 'package:firebase_notifications/notifications.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Notifications notification = Notifications();
  @override
  void initState() {
    super.initState();
   
    notification.firebaseInit();
    notification.requestNotificationPermission();
    notification.isTokenRefresh();
    notification.getDeviceToken().then((value) {
      print(value);
      print("DEVICE TOKIN");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text("rabia"))),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [Text("my app")],
      ),
    );
  }
}
