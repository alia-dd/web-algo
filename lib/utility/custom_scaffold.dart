import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomScaffold extends StatelessWidget {
  final Widget? child;
  final String tlText;
  const CustomScaffold({
    super.key,
    required this.tlText,
    required this.child,
  });


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: BackButton(color: Theme.of(context).colorScheme.primary),
        title: Text(

          tlText + ' Algorithm',
          style: GoogleFonts.lato(
            fontSize: 20.0, fontWeight: FontWeight.bold
          ),
        ),
        iconTheme: IconThemeData(
          color: Theme.of(context).colorScheme.primary,
        ),
        elevation : 0,
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Container(
            height: double.infinity,
            width: double.infinity,
            child: SafeArea(child: child!),
          )
        ],
      ),
    );
  }
}
