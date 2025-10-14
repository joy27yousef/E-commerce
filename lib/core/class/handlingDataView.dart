import 'package:flutter/material.dart';
import 'package:e_commerce/core/errors/errorModel.dart';
import 'package:e_commerce/core/constant/AppImages.dart';
import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/class/apiState.dart'; 

class HandlingDataView extends StatelessWidget {
  final RequestState state; 
  final Widget child; 
  final ErrorModel? error; 

  const HandlingDataView({
    super.key,
    required this.state,
    required this.child,
    this.error,
  });

  @override
  Widget build(BuildContext context) {
    switch (state) {
      case RequestState.loading:
        return Center(child: Text('loading'));
      case RequestState.error:
        return _buildErrorWidget(context);
      case RequestState.success:
        return child;
      default:
        return child;
    }
  }

  Widget _buildErrorWidget(BuildContext context) {
    return Center(
      child: Container(
        height: 220,
        width: 320,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.all(Radius.circular(20)),
          border: Border.all(color: Appcolor.black, width: 4),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(Appimages.login1, width: 100),
            const SizedBox(height: 10),
            Text(
              error?.errorMessage ?? "حدث خطأ غير متوقع",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.redAccent,
                  ),
            ),
            const SizedBox(height: 5),
            Text(
              "رمز الخطأ: ${error?.status ?? '---'}",
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
