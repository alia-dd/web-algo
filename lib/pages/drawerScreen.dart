import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import '../utility/themeTogglebutton.dart';

class DrawerScreen extends StatefulWidget {
  final Function(int) onItemSelected;

  const DrawerScreen({super.key, required this.onItemSelected});

  @override
  State<DrawerScreen> createState() => _DrawerScreen();
}
class _DrawerScreen extends State<DrawerScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.secondary,
      body:ListView(children: [
        SizedBox(height: 100,),
        Container(
          width: 200,
          alignment: Alignment.topRight,
          child: ThemeToggleButton(),
        ),
        SizedBox(height: 30,),
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 50,),
            drawerList(Icons.home, "Home", 0, context, 20),
            drawerList(Icons.sort, "Sorting Algorithm", 1, context,20),
            drawerList(Icons.search, "Searching Algorithms", 2, context,20),
            drawerList(Icons.alt_route, "Pathfinding Algorithm", 2, context,20),
            drawerList(Icons.device_hub, "Graph Algorithm", 2, context,20),

          ],
        ),
      ],)

    );
  }

  Widget drawerList(IconData icon, String text, int index, BuildContext context, double mar) {
    return GestureDetector(
      onTap: () {
        widget.onItemSelected(index);          // tell parent which page
        ZoomDrawer.of(context)!.close(); // close the drawer
      },
      child: Container(
        margin: EdgeInsets.only(left: mar, bottom: 12,),
        child: Row(
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 12),
            Text(
              text,
              style: const TextStyle(
                fontSize: 14.7,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
