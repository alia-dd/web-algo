import '../utility/custom_scaffold2.dart';
import 'package:flutter/material.dart';
import '../utility/mytext.dart';

class nextAlgo extends StatefulWidget {
  const nextAlgo({super.key});

  @override
  State<nextAlgo> createState() => _nextAlgoState();
}

class _nextAlgoState extends State<nextAlgo> {
  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      tlText: "",
        acText: ' Algorithm      ',
        child:  Container(
          // width: 200,
          alignment: Alignment.center,
          child: MyText(
            myLableText: "Coming soon....",
            fontSize: 18,
            color: Theme.of(context).colorScheme.secondary,
          ),
        ),
    );
  }
}
