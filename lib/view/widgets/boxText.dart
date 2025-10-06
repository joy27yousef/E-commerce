import 'package:flutter/material.dart';

class Boxtext extends StatelessWidget {
  final Color color;
  final void Function() ontapfun;
  final String text;

  const Boxtext({
    super.key,
    required this.color,
    required this.ontapfun,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontapfun,
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.all(Radius.circular(6)),
        ),
        child: Center(
          child: Text(
            text,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium!.copyWith(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
