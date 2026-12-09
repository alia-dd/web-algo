import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:implicitly_animated_reorderable_list_2/implicitly_animated_reorderable_list_2.dart';
import 'package:implicitly_animated_reorderable_list_2/transitions.dart';

class quickSortAnim extends StatefulWidget {
  final List<int> list;
  final int? i;
  final int? j;
  final int? pivotIndex;
  const quickSortAnim({
    super.key,
    required this.list,
    this.i,
    this.j,
    this.pivotIndex,
  });

  @override
  State<quickSortAnim> createState() => _quickSortAnimState();
}

class _quickSortAnimState extends State<quickSortAnim> {
  late List<int> _items;

  @override
  void initState() {
    super.initState();
    _items = List.from(widget.list);
  }

  @override
  void didUpdateWidget(covariant quickSortAnim oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.list != oldWidget.list) {
      setState(() {
        _items = List.from(widget.list);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: ImplicitlyAnimatedList<int>(
        items: widget.list,
        scrollDirection: Axis.horizontal,
        insertDuration: const Duration(milliseconds: 600),
        removeDuration: const Duration(milliseconds: 600),
        areItemsTheSame: (a, b) => a == b,
        itemBuilder: (context, itemAnimation, item, index) {
          final bool isSwapped =
              index == widget.i || (widget.j != null && index == widget.j);
          final bool ispivot =
              widget.pivotIndex != null && index == widget.pivotIndex;
          print("index:$index");
          return SizeFadeTransition(
            key: ObjectKey(item + index),
            animation: itemAnimation,
            curve: Curves.easeInOut,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  width: 12,
                  height: item * 8.0,
                  decoration: BoxDecoration(
                    color: ispivot ? Colors.blue : (isSwapped ? Theme.of(context).colorScheme.onTertiary : Theme.of(context).colorScheme.secondary),
                    borderRadius: BorderRadius.only(topLeft:Radius.circular(4),topRight: Radius.circular(4)),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
