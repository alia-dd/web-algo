import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyButton2 extends StatelessWidget {
  final Icon icon;
  final double iconSize;
  final void Function()? onTap;
  const MyButton2({
    super.key,
    required this.icon,
    required this.iconSize,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // final Color iconColor = Theme.of(context).colorScheme.surface;

    return Container(
      width: iconSize + 16,  // add some padding if desired
      height: iconSize + 16, // add some padding if desired
      decoration: BoxDecoration(
        // color: iconColor,
        shape: BoxShape.circle,
      ),
      child: IconButton(
        onPressed: onTap,
        icon: icon,
        iconSize: iconSize,
        padding: EdgeInsets.zero, // remove default padding
        constraints: BoxConstraints(), // allow container to control size
      ),
    );

  }
}
