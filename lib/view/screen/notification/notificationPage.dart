import 'package:e_commerce/view/screen/notification/widgets/message.dart';
import 'package:flutter/material.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: 16),
        child: ListView(children: [Message(), Message(), Message()]),
      ),
    );
  }
}
