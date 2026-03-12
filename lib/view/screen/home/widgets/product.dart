// import 'package:e_commerce/core/constant/AppImages.dart';
// import 'package:e_commerce/core/constant/AppRoutes.dart';
// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';

// class ProductPart extends StatelessWidget {
//   const ProductPart({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: () {
//         context.pushNamed(AppRoutes.productPage);
//       },
//       borderRadius: BorderRadius.circular(20),
//       child: Container(
//         height: 280,
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(15),
//           color: const Color.fromARGB(255, 251, 251, 251),
//         ),
//         child: ListView.builder(
//           itemCount: 5,
//           scrollDirection: Axis.horizontal,
//           itemBuilder: (context, i) => Container(
//             height: 265,
//             width: 153,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.all(Radius.circular(6)),
//             ),
//             margin: EdgeInsets.only(right: 16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   height: 202,
//                   width: 160,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.all(Radius.circular(8)),
//                     image: DecorationImage(
//                       fit: BoxFit.cover,
//                       image: AssetImage(Appimages.product),
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: 5),
//                 Text(
//                   'Samsung Galaxy S24 Ultra Dual Sim',
//                   style: Theme.of(
//                     context,
//                   ).textTheme.bodyMedium!.copyWith(fontSize: 13),
//                 ),
//                 SizedBox(height: 5),
//                 Text(
//                   '12 USD',
//                   style: Theme.of(context).textTheme.bodyMedium!.copyWith(
//                     fontWeight: FontWeight.w700,
//                     fontSize: 13,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
