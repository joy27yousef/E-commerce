import 'package:e_commerce/view/screen/userProfile/orderHistory/widgets/orderFilter.dart';
import 'package:e_commerce/view/screen/userProfile/orderHistory/widgets/orderList.dart';
import 'package:e_commerce/view/widgets/appBartitle.dart';
import 'package:flutter/material.dart';

class OrderHistoryPage extends StatelessWidget {
  const OrderHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 85,
        automaticallyImplyLeading: false,
        title: AppbarTitle(),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(children: [OrderFilter(), Orderlist()]),
      ),
    );
  }
}
