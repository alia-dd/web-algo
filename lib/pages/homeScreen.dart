import 'package:algorithm_visualizer/utility/mytext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import '../methods/sorting_methods.dart';

class Homescreen extends StatefulWidget {
  final Function(int) onItemSelected;

  const Homescreen({super.key, required this.onItemSelected});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  SortingMethods sortingMethods = SortingMethods();
  List<int> sortedList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.menu, color: Theme.of(context).colorScheme.primary),
          onPressed: () {
            if (ZoomDrawer.of(context)!.isOpen()) {
              ZoomDrawer.of(context)!.close();
            } else {
              ZoomDrawer.of(context)!.open();
            }
          },
        ),
        iconTheme: IconThemeData(color: Theme.of(context).colorScheme.primary),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              Text(
                "Welcome to Algorithm Visualizer",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),

              const SizedBox(height: 16),

              const Text(
                "This project helps you understand how different algorithms work "
                "through visualizations. You can explore sorting algorithms, "
                "and more will be added soon such as searching, pathfinding, "
                "and graph algorithms.",
                style: TextStyle(fontSize: 16, height: 1.5),
              ),

              const SizedBox(height: 40),

              const Text(
                "Available Algorithms:",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 16),

              // Sorting Button
              ElevatedButton.icon(
                icon: const Icon(Icons.sort),
                label: const Text("Sorting Algorithms"),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: () {
                  widget.onItemSelected(1);
                },
              ),

              const SizedBox(height: 12),

              // Coming soon sections
              ElevatedButton.icon(
                icon: const Icon(Icons.search),
                label: const Text("Searching Algorithms (Coming Soon)"),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  backgroundColor: Colors.grey[400],
                ),
                onPressed: null,
              ),

              const SizedBox(height: 12),

              ElevatedButton.icon(
                icon: const Icon(Icons.alt_route),
                label: const Text("Pathfinding Algorithms (Coming Soon)"),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  backgroundColor: Colors.grey[400],
                ),
                onPressed: null,
              ),

              const SizedBox(height: 12),

              ElevatedButton.icon(
                icon: const Icon(Icons.device_hub),
                label: const Text("Graph Algorithms (Coming Soon)"),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  backgroundColor: Colors.grey[400],
                ),
                onPressed: null,
              ),

              const SizedBox(height: 60),


              const Center(
                child: Text(
                  "© 2025 Algorithm Visualizer by Alia",
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
