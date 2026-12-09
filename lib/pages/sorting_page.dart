import 'package:algorithm_visualizer/Animation/quickSortAnimation.dart';
import 'package:algorithm_visualizer/Animation/mergeSortAnimation.dart';
import 'package:algorithm_visualizer/Animation/mainSortAnimation.dart';
import 'package:algorithm_visualizer/utility/custom_scaffold2.dart';
import 'package:flutter_syntax_view/flutter_syntax_view.dart';
import 'package:algorithm_visualizer/global/global_var.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import '../Animation/nextSortAnimation.dart';
import '../methods/sorting_methods.dart';
import '../utility/buttonWidget2.dart';
import 'package:flutter/material.dart';
import '../utility/buttonWidget.dart';
import '../utility/mytext.dart';
import '../theme/theme.dart';

class SortingPage extends StatefulWidget {
  final String? sortingName;
  final Map<String, dynamic> data;
  const SortingPage({super.key, required this.sortingName, required this.data});

  @override
  State<SortingPage> createState() => _SortingPageState();
}

class _SortingPageState extends State<SortingPage> {
  SortingMethods sortingMethods = SortingMethods();
  bool showDescription = true;
  bool isSorting = false;
  int? lastI, lastJ, spacing, pivotIndex;

  late final Map<String, Stream<SortingStep> Function()> sortAlgorithms;
  late final Map<String, Widget Function(List<int>)> sortAnimations;

  @override
  void initState() {
    super.initState();
    sortingMethods.generateRandomArray(arraySize);

    sortAlgorithms = {
      'bubble sort': () => sortingMethods.bubbleSort(),
      'insertion sort': () => sortingMethods.insertionSort(),
      'selection sort': () => sortingMethods.selectionSort(),
      'merge sort': () => sortingMethods.mergeSort(),
      'quick sort': () => sortingMethods.quickSort(),
    };

    sortAnimations = {
      'bubble sort': (list) => mainSortingAnim(list: list, i: lastI, j: lastJ),
      'insertion sort': (list) =>
          mainSortingAnim(list: list, i: lastI, j: lastJ),
      'selection sort': (list) =>
          mainSortingAnim(list: list, i: lastI, j: lastJ),
      'merge sort': (list) =>
          mergeSortAnim(list: list, i: lastI, j: lastJ, spacing: spacing),
      'quick sort': (list) =>
          quickSortAnim(list: list, i: lastI, j: lastJ, pivotIndex: pivotIndex),
    };
  }

  Stream<SortingStep> getSortingStream() {
    return sortAlgorithms[widget.sortingName!.toLowerCase()]?.call() ??
        sortingMethods.mergeSort();
  }

  Widget getSortingAnimation(List<int> list) {
    print(widget.sortingName!.toLowerCase());
    return sortAnimations[widget.sortingName!.toLowerCase()]?.call(list) ??
        nextSortAnim();
  }

  void startSorting() async {
    if(isSorting) return;
    isSorting = true;

    await for (final step in getSortingStream()) {
      if (!isSorting) break;
      setState(() {
        sortingMethods.numberList = step.snapshot;
        lastI = step.i;
        lastJ = step.j;
        spacing = step.spacing;
        pivotIndex = step.pivotIndex;
      });
    }
    isSorting = false;
  }

  void stopSorting() {
    setState(() {
      isSorting = false;
      sortingMethods.generateRandomArray(arraySize); // reset array
      lastI = null;
      lastJ = null;
      spacing = null;
      pivotIndex = null;
    });
  }


  @override
  Widget build(BuildContext context) {
    List<int> list = sortingMethods.numberList;
    int min = 5;
    int max = 23;

    return CustomScaffold(
      tlText: widget.data['name']?? "No Name",
      acText: widget.data['timeComplexity'] + "     " ?? "No Time Complexity",
      useBackButton: true,
      child: Column(
        children: [

          //// Animation container
          Expanded(
            flex: 3,
            child: Container(
              color: Theme.of(context).colorScheme.surface,
              child: getSortingAnimation(list),
            ),
          ),

          // Description / Code section + slider
          Expanded(
            flex: 7,
            child: Column(
              children: [


                // buttons
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              width: 3,
                              color: showDescription
                                  ? Theme.of(context).colorScheme.primary
                                  : Colors.transparent,
                            ),
                          ),
                        ),
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            elevation: 0,
                            foregroundColor: showDescription
                                ? Theme.of(context).colorScheme.primary
                                : Theme.of(context).colorScheme.secondary,
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.zero,
                            ),
                          ),
                          onPressed: () {
                            setState(() {
                              showDescription = true;
                            });
                          },
                          icon: const Icon(Icons.info_outline),
                          label: const Text("Description"),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              width: 3,
                              color: !showDescription
                                  ? Theme.of(context).colorScheme.primary
                                  : Colors.transparent,
                            ),
                          ),
                        ),
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            elevation: 0,
                            foregroundColor: !showDescription
                                ? Theme.of(context).colorScheme.primary
                                : Theme.of(context).colorScheme.secondary,
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.zero,
                            ),
                          ),
                          onPressed: () {
                            setState(() {
                              showDescription = false;
                            });
                          },
                          icon: const Icon(Icons.code),
                          label: const Text("Code"),
                        ),
                      ),
                    ),
                  ],
                ),


                // Scrollable area
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: showDescription
                        ? ListView(
                            children: [
                              MarkdownBody(
                                data:
                                    widget.data['description'] ??
                                    "No description available",
                                styleSheet: MarkdownStyleSheet(
                                  pPadding: EdgeInsets.all(5),
                                  h1Padding: EdgeInsets.all(5),
                                  h1: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onPrimary,
                                  ),
                                  p: TextStyle(
                                    fontSize: 15,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onPrimary,
                                    height: 1.4,
                                  ),
                                ),
                              ),
                            ],
                          )
                        : widget.data['exampleCode'] != null
                        ? ListView(
                            children: [
                              SyntaxView(
                                code: widget.data['exampleCode']!,
                                syntax: Syntax.DART,
                                syntaxTheme: Theme.of(context)
                                    .extension<SyntaxThemeExtension>()
                                    ?.syntaxTheme,
                                fontSize: 12.0,
                                withZoom: true,
                                withLinesCount: true,
                                expanded: false,
                                selectable: true,
                              ),
                            ],
                          )
                        : Text(
                            "// No code provided",
                            style: TextStyle(fontSize: 12),
                          ),
                  ),
                ),


                Container(
                  color: Theme.of(context).colorScheme.secondary,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(width: 6),
                      MyButton2(
                        icon: Icon(Icons.remove),
                        iconSize: 18,
                        onTap: () {
                          if (arraySize > min) {
                            setState(() {
                              arraySize--;
                              sortingMethods.generateRandomArray(arraySize);
                            });
                          }
                        },
                      ),
                      const SizedBox(width: 15),
                      Container(
                        width: 35,
                        height: 25,
                        alignment: Alignment.topCenter,
                        child: MyText(
                          myLableText: '$arraySize',
                          fontSize: 20.0,
                          color: Theme.of(context).colorScheme.onPrimary,
                        ),
                      ),
                      const SizedBox(width: 15),
                      MyButton2(
                        icon: Icon(Icons.add),
                        iconSize: 18,
                        onTap: () {
                          if (arraySize < max) {
                            setState(() {
                              arraySize++;
                              sortingMethods.generateRandomArray(arraySize);
                            });
                          }
                        },
                      ),
                      const SizedBox(width: 15),
                      MyButton2(
                        icon: Icon(Icons.refresh),
                        iconSize: 18,
                        onTap: () {
                          setState(() {
                            stopSorting();
                          });
                        },
                      ),
                      const SizedBox(width: 30),
                      Expanded(
                        child: MyButton(
                          btnText: 'Start',
                          onTap: () {
                            startSorting();
                          },
                        ),
                      ),
                    ],
                  ),
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }
}
