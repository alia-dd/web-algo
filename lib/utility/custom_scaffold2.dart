import 'package:algorithm_visualizer/pages/homeScreen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomScaffold extends StatelessWidget {
  final Widget? child;
  final String tlText;
  final String acText;
  final bool useBackButton;
  const CustomScaffold({
    super.key,
    required this.acText,
    required this.tlText,
    required this.child,
    this.useBackButton = false,
  });

  @override
  Widget build(BuildContext context) {
    Widget? leadingIcon;

    leadingIcon = useBackButton
        ? IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: Theme.of(context).colorScheme.primary,
            ),
            onPressed: () => Navigator.pop(context),
          )
        : IconButton(
            icon: Icon(
              Icons.menu,
              color: Theme.of(context).colorScheme.primary,
            ),
            onPressed: () {
              if (ZoomDrawer.of(context)!.isOpen()) {
                ZoomDrawer.of(context)!.close();
              } else {
                ZoomDrawer.of(context)!.open();
              }
            },
          );

    return Scaffold(
      appBar: AppBar(
        leading: leadingIcon,
        iconTheme: IconThemeData(color: Theme.of(context).colorScheme.primary),
        elevation: 0,
        title: Text(
            tlText.isEmpty ? '' : tlText,
            style: GoogleFonts.lato(
              color: Theme.of(context).colorScheme.onTertiary,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        centerTitle: true,
        actions: [
          Text(
            acText.isEmpty ? '' : acText,
            style: GoogleFonts.lato(
              color: Theme.of(context).colorScheme.onTertiary,
            ),
          ),
        ],
      ),

      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Container(
            // height: double.infinity,
            width: double.infinity,
            child: SafeArea(child: child!),
          ),
        ],
      ),
    );
  }
}
