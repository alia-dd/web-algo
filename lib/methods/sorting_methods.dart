import 'dart:math';
class SortingMethods {
  List<int> numberList = [];

  void generateRandomArray(int arraySize) {
    numberList.clear();
    for (int i = 1; i <= arraySize; i++) {
      numberList.add(i);
    }
    print(numberList);
    shuffleList();
    print(numberList);
  }

  void shuffleList() {
    numberList.shuffle(Random());
  }


  Stream<SortingStep> bubbleSort()async* {
    var list = [...numberList];
    int length = list.length;
    for (int i = 0; i < length - 1; i++) {
      for (int j = 0; j < length - i - 1; j++) {
        if (list[j] > list[j + 1]) {
          int temp = list[j];
          list[j] = list[j + 1];
          list[j + 1] = temp;
          // yield ([...list], i: j, j: j + 1);
          yield SortingStep([...list], i: j, j: j + 1);

          await Future.delayed(const Duration(milliseconds: 1000));
        }

        // print(list);
      }
    }
    numberList = list;
    yield SortingStep([...list]);
  }


  Stream<SortingStep> insertionSort() async* {
    var list = [...numberList];
    final int length = list.length;

    for (int i = 1; i < length; i++) {
      final int currentValue = list[i];
      int insertIndex = i;

      for (int j = i - 1; j >= 0; j--) {
        if (list[j] > currentValue) {
          insertIndex = j;
        } else {
          break;
        }
      }
      if (insertIndex != i) {
        list.removeAt(i);
        list.insert(insertIndex, currentValue);
      }
      yield SortingStep([...list], i: insertIndex, j: i);
      await Future.delayed(const Duration(milliseconds: 1000));
    }

    numberList = list;
    yield SortingStep([...list]);
  }


  Stream<SortingStep> selectionSort()async* {
    var list = [...numberList];
    int length = list.length;
    for (int i = 0; i < length - 1; i++) {
      int minIndex = i;
      for (int j = i + 1; j < length; j++) {
        if (list[j] < list[minIndex]) {
          minIndex = j;
        }
      }
      int currentValue = list.removeAt(minIndex);
      list.insert(i, currentValue);
      yield SortingStep([...list], i: i, j: null);
      await Future.delayed(const Duration(milliseconds: 1000));
      // print("sorting $list");
    }

    numberList = list;
    yield SortingStep([...list]);
  }


//  😭😭😭😭 whyyy
  Stream<SortingStep> mergeSort() async* {
    var list = [...numberList];

    Stream<SortingStep> merge(
        List<int> list, List<int> left, List<int> right, int start, int mid) async* {
      int i = 0, j = 0, k = start;

      while (i < left.length && j < right.length) {
        list[k++] = (left[i] <= right[j]) ? left[i++] : right[j++];
        yield SortingStep([...list], spacing: mid, i: k - 1);
        await Future.delayed(const Duration(milliseconds: 500));
      }
      while (i < left.length) {
        list[k++] = left[i++];
        yield SortingStep([...list], spacing: mid, i: k - 1);
        await Future.delayed(const Duration(milliseconds: 500));
      }
      while (j < right.length) {
        list[k++] = right[j++];
        yield SortingStep([...list], spacing: mid, i: k - 1);
        await Future.delayed(const Duration(milliseconds: 500));
      }
    }
    Stream<SortingStep> divList(int start, int end) async* {
      if (end - start <= 1) return;

      final mid = (start + end) ~/ 2;

      await for (final step in divList(start, mid)) yield step;
      yield SortingStep([...list], spacing: mid);
      await for (final step in divList(mid, end)) yield step;

      final left = list.sublist(start, mid);
      final right = list.sublist(mid, end);

      await for (final step in merge(list, left, right, start, mid)) yield step;
      await Future.delayed(const Duration(milliseconds: 1000));
    }

    await for (final step in divList(0, list.length)) {
      print("sorting👂 $list");
      yield step;
    }
    yield SortingStep([...list]);
  }



  Stream<SortingStep> quickSort()async* {
    var list = [...numberList];

    Stream<SortingStep> partition(list, low, high)async* {
      int pivot = list[high];
      int i = low - 1;
      for (int j = low; j < high; j++) {
        if (list[j] <= pivot) {
          i += 1;
          int temp = list[i];
          list[i] = list[j];
          list[j] = temp;
        }
        yield SortingStep([...list], i: i, j: j, pivotIndex: high);
        await Future.delayed(const Duration(milliseconds: 1000));
        }
      int temp = list[i + 1];
      list[i + 1] = list[high];
      list[high] = temp;
      yield SortingStep([...list], i: (i + 1), j: high, pivotIndex: (i + 1));

      // return i + 1;
    }

    Stream<SortingStep> sortQuick(List<int> list, {int low = 0, int? high})async* {
      high ??= list.length - 1;
      if (low < high) {
        int pivotIndex = -1;

        await for( var p in partition(list, low, high)){
           pivotIndex = p.pivotIndex ?? pivotIndex;
           yield p;
        };
        yield* sortQuick(list, low: low, high: pivotIndex - 1);
        yield* sortQuick(list, low: pivotIndex + 1, high: high);
      }
    }
    yield* sortQuick(list);
    yield SortingStep([...list]);
    print("unsorting q $list");
    // sortQuick(list);
    print("sorting $list");
    // return list;
  }



  Stream<SortingStep> countingSort()async* {
    List<int> list = numberList;

    int maxVal = list.reduce(max);

    List<int> count = List.filled(maxVal + 1, 0);

    for (int num in list) {
      count[num] += 1;
    }

    list.clear();

    for (int i = 0; i < count.length; i++) {
      while (count[i] > 0) {
        list.add(i);
        count[i] -= 1;
      }
    }

    yield SortingStep([...list]);
    // return list;
  }


  List<int> radixSort() {
    List<int> list = numberList;
    List<List<int>> radixList = List.generate(10,(_) => <int>[]);

    int maxVal = list.reduce(max);
    int exp = 1;
    while(maxVal ~/ exp > 0){
      while(list.isNotEmpty){
        int val = list.removeLast();
        int radixIndex = (val ~/ exp )% 10;
        radixList[radixIndex].add(val);
      }
      for(var bucket in radixList){
        while(bucket.isNotEmpty){
          int val = bucket.removeLast();
          list.add(val);
        }
      }
      exp *= 10;
    }

    return list;
  }

}

class SortingStep {
  final List<int> snapshot;
  final int? i;
  final int? j;
  final int? spacing;
  final int? pivotIndex;
  SortingStep(this.snapshot, {this.i, this.j,this.spacing, this.pivotIndex});
}
