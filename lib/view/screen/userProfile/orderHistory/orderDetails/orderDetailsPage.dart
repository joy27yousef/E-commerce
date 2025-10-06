import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppImages.dart';
import 'package:e_commerce/view/screen/userProfile/orderHistory/orderDetails/widgets/orderdetailsTitle.dart';
import 'package:e_commerce/view/screen/userProfile/orderHistory/orderDetails/widgets/orderdetaiksTable.dart';
import 'package:e_commerce/view/screen/userProfile/orderHistory/orderDetails/widgets/orderdetailsSummary.dart';
import 'package:e_commerce/view/screen/userProfile/orderHistory/orderDetails/widgets/orderdetailsList.dart';
import 'package:e_commerce/view/screen/userProfile/orderHistory/orderDetails/widgets/ordertdetailsAdress.dart';
import 'package:e_commerce/view/widgets/appBartitle.dart';
import 'package:e_commerce/view/widgets/leadingBack.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class OrderDetailsPage extends StatelessWidget {
  const OrderDetailsPage({super.key});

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
        child: ListView(
          children: [
            OrderdetailsTitle(),
            OrderdetaiksTable(),
            OrdertdetailsAdress(),
            OrderdetailsList(),
            OrderdetailsSummary(),
          ],
        ),
      ),
    );
  }
}
