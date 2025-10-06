import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:flutter/material.dart';

class OrderdetaiksTable extends StatelessWidget {
  const OrderdetaiksTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 30),
        Row(
          children: [
            Expanded(
              child: Table(
                border: TableBorder.all(
                  color: Appcolor.greyLight,
                  width: 0.5,
                  borderRadius: BorderRadius.circular(8),
                ),
                columnWidths: const {0: FlexColumnWidth(1)},
                children: [
                  TableRow(
                    decoration: BoxDecoration(
                      color: Appcolor.mainLight,
                      borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(8),
                        topLeft: Radius.circular(8),
                      ),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(4),
                        child: Center(
                          child: Text(
                            'Items',
                            style: Theme.of(context).textTheme.bodyMedium!
                                .copyWith(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                  TableRow(
                    decoration: BoxDecoration(color: const Color(0xFFEBF3F9)),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(4),
                        child: Center(
                          child: Text(
                            '3',
                            style: Theme.of(context).textTheme.titleLarge!
                                .copyWith(color: Appcolor.black, fontSize: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 15), // مسافة بين الجداول
            Expanded(
              child: Table(
                border: TableBorder.all(
                  color: Appcolor.greyLight,
                  width: 0.5,
                  borderRadius: BorderRadius.circular(8),
                ),
                columnWidths: const {0: FlexColumnWidth(1)},
                children: [
                  TableRow(
                    decoration: BoxDecoration(
                      color: Appcolor.mainLight,
                      borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(8),
                        topLeft: Radius.circular(8),
                      ),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(4),
                        child: Center(
                          child: Text(
                            'Price',
                            style: Theme.of(context).textTheme.bodyMedium!
                                .copyWith(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                  TableRow(
                    decoration: BoxDecoration(color: const Color(0xFFEBF3F9)),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(4),
                        child: Center(
                          child: Text(
                            '\$40',
                            style: Theme.of(context).textTheme.titleLarge!
                                .copyWith(color: Appcolor.black, fontSize: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Table(
                border: TableBorder.all(
                  color: Appcolor.greyLight,
                  width: 0.5,
                  borderRadius: BorderRadius.circular(8),
                ),
                columnWidths: const {0: FlexColumnWidth(1)},
                children: [
                  TableRow(
                    decoration: BoxDecoration(
                      color: Appcolor.mainLight,
                      borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(8),
                        topLeft: Radius.circular(8),
                      ),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(4),
                        child: Center(
                          child: Text(
                            'Quantity',
                            style: Theme.of(context).textTheme.bodyMedium!
                                .copyWith(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                  TableRow(
                    decoration: BoxDecoration(color: const Color(0xFFEBF3F9)),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(4),
                        child: Center(
                          child: Text(
                            '3',
                            style: Theme.of(context).textTheme.titleLarge!
                                .copyWith(color: Appcolor.black, fontSize: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 25),
      ],
    );
  }
}
