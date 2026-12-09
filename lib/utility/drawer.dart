// import 'package:algorithm_visualizer/utility/mytext.dart';
// import 'package:flutter/material.dart';
//
// import '../pages/homeScreen.dart';
// import '../pages/visualize_ page_nav.dart';
//
// class MyDrawer extends StatelessWidget {
//   const MyDrawer({super.key});
//
//   final List<Map<String, dynamic>> menuItem = const[
//     {"title":"Home","icon":Icons.home, "page": Homescreen()},
//     {"title":"Sorting Algorithm","icon":Icons.sort, "page": visualizerPageNav()},
//     {"title":"about","icon":Icons.info}
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       child: ListView(
//         padding: EdgeInsets.zero,
//         children: [
//            DrawerHeader(
//              decoration: BoxDecoration(color: Theme.of(context).colorScheme.secondary),
//             child: MyText(
//             myLableText: "My App",
//             fontSize: 20.0,
//             color: Theme.of(context).colorScheme.primary,
//             ),
//           ),
//           ...menuItem.map((item)=> ListTile(
//             leading: Icon(item["icon"]),
//             title: Text(item["title"]),
//             onTap:(){
//               Navigator.pop(context);
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => item["page"]),
//               );
//             },
//           )),
//         ],
//       ),
//     );
//   }
// }
