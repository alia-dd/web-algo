import 'package:algorithm_visualizer/utility/mytext.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class nextSortAnim extends StatefulWidget {
  const nextSortAnim({super.key});

  @override
  State<nextSortAnim> createState() => _nextSortAnimState();
}

class _nextSortAnimState extends State<nextSortAnim> {
  @override
  Widget build(BuildContext context) {
    return  Container(
        // width: 200,
        alignment: Alignment.center,
        child: MyText(
          myLableText: "Coming soon....",
          fontSize: 18,
          color: Theme.of(context).colorScheme.secondary,
        ),
      );
  }
}
