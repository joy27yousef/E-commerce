import 'package:e_commerce/view/screen/userProfile/widgets/profileOptions.dart';
import 'package:e_commerce/view/screen/userProfile/widgets/userImage.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: ListView(children: [UserImage(), ProfileOptions()]));
  }
}
