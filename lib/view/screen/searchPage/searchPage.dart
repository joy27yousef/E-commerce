import 'package:e_commerce/view/screen/home/widgets/product.dart';
import 'package:e_commerce/view/screen/searchPage/widgets/searchAppBar.dart';
import 'package:e_commerce/view/screen/searchPage/widgets/searchFilter.dart';
import 'package:flutter/material.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 85,
        automaticallyImplyLeading: false,
        title: SearchAppBar(),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(children: [SearchFilter(),
        //  Product()
         ]),
      ),
    );
  }
}
