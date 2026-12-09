import 'package:algorithm_visualizer/pages/sorting_page.dart';
import 'package:flutter/material.dart';
import '../global/global_var.dart';
import '../utility/custom_scaffold2.dart';
import '../utility/mytext.dart';

class visualizerPageNav extends StatefulWidget {
  const visualizerPageNav({super.key});

  @override
  State<visualizerPageNav> createState() => _visualizerPageNavState();
}

class _visualizerPageNavState extends State<visualizerPageNav> {

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadAlgorithms();
  }

  void loadAlgorithms() async {
    try {
      setState(() {
        if(algorithms.isNotEmpty) {
          isLoading = false;
        }else{
          isLoading = true;
        }
      });
    } catch (e) {
      print("Error: $e");
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      tlText: "",
      acText: 'Sorting Algorithm      ',
      child: isLoading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: algorithms.length,
              itemBuilder: (context, index) {
                final algo = algorithms[index];
                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (context) =>
                            SortingPage(
                              sortingName: algo['name'] ?? "Unknown",
                              data: algo,
                            ),
                      ),
                    );
                  },
                  child: Card(
                    margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    elevation: 30,
                    color: Theme.of(context).colorScheme.surface,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MyText(
                            myLableText: algo['name'] ?? "No Name",
                            fontSize: 20,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                          SizedBox(height: 8),
                          MyText(
                            myLableText:
                                algo['description'] ?? "No Description",
                            fontSize: 16,
                            color: Theme.of(context).colorScheme.secondary,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 8),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.blueAccent.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: MyText(
                              myLableText: algo['category'] ?? "No Category",
                              fontSize: 14,
                              color: Colors.blueAccent,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
