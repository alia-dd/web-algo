import 'package:algorithm_visualizer/pages/nextAlgo.dart';
import 'package:algorithm_visualizer/pages/visualize_%20page_nav.dart';
import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import '../Animation/nextSortAnimation.dart';
import '../utility/custom_scaffold.dart';
import '../utility/drawer.dart';
import 'drawerScreen.dart';
import 'homeScreen.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _currentPage = 0;


  void _onItemSelected(int index) {
    setState(() {
      _currentPage = index;
    });
  }

  @override
  Widget build(BuildContext context) {

    final List<Widget> _pages = [
      Homescreen(onItemSelected: _onItemSelected),
      visualizerPageNav(),
      nextAlgo(), // space holder
    ];

    return ZoomDrawer(
      menuScreen: DrawerScreen(onItemSelected: _onItemSelected),
      mainScreen: _pages[_currentPage],
      borderRadius: 25.0,
      showShadow: true,
      angle: 0.0,
      menuBackgroundColor: Theme.of(context).colorScheme.secondary,
    );
  }
}
