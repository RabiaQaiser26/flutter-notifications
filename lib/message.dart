import 'package:flutter/material.dart';

class MessageScreen extends StatefulWidget {
  const MessageScreen ({super.key});

  @override
  State<MessageScreen > createState() => _MessageState();
}

class _MessageState extends State<MessageScreen > {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text("Messaging"))),
      body: Column(
        children: [
          Center(child: Text("Messaging")),
        ],
      ),
    );
  }
}
