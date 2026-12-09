// import 'dart:math';
//
// class SortingMethods {
//   List<int> numberList = [];
//
//   void generateRandomArray(int arraySize) {
//     for (int i = 0; i < arraySize; i++) {
//       numberList.add(i);
//     }
//     shuffleList();
//   }
//
//   void shuffleList() {
//     numberList.shuffle(Random());
//   }
//

  // List<int> bubbleSort() {
  //   List<int> list = numberList;
  //   int length = list.length;
  //   for (int i = 0; i < length - 1; i++) {
  //     for (int j = 0; j < length - i - 1; j++) {
  //       if (list[j] > list[j + 1]) {
  //         int temp = list[j];
  //         list[j] = list[j + 1];
  //         list[j + 1] = temp;
  //       }
  //       // print(list);
  //     }
  //   }
  //   return list;
  // }
//
//
//   List<int> insertionSort() {
//     List<int> list = numberList;
//     int length = list.length;
//     for (int i = 1; i < length; i++) {
//       int insertIndex = i;
//       int currentValue = list.removeAt(i);
//       for (int j = i - 1; j >= 0; j--) {
//         if (list[j] > currentValue) {
//           insertIndex = j;
//         }
//       }
//       list.insert(insertIndex, currentValue);
//       // print("sorting $list");
//     }
//     return list;
//   }
//
//
//   List<int> selectionSort() {
//     List<int> list = numberList;
//     int length = list.length;
//     for (int i = 0; i < length - 1; i++) {
//       int minIndex = i;
//       for (int j = i + 1; j < length; j++) {
//         if (list[j] < list[minIndex]) {
//           minIndex = j;
//         }
//       }
//       int currentValue = list.removeAt(minIndex);
//       list.insert(i, currentValue);
//       // print("sorting $list");
//     }
//
//     return list;
//   }
//
//
//   List<int> mergeSort() {
//     List<int> list = [];
//
//     List<int> merge(left, right) {
//       List<int> result = [];
//       int i = 0;
//       int j = 0;
//       while (i < left.length && j < right.length) {
//         if (left[i] < right[j]) {
//           result.add(left[i]);
//           i++;
//         } else {
//           result.add(right[j]);
//           j++;
//         }
//         print("left: $left ,right: $right");
//         print("sorting $result");
//       }
//       result.addAll(left.sublist(i));
//       result.addAll(right.sublist(j));
//       return result;
//     }
//
//     List<int> sortMerge(List<int> unsortedList) {
//       if (unsortedList.length <= 1) {
//         return unsortedList;
//       }
//       int mid = unsortedList.length ~/ 2;
//       List<int> leftHalf = unsortedList.sublist(0, mid);
//       List<int> rightHalf = unsortedList.sublist(mid);
//
//       List<int> sortedLeft = sortMerge(leftHalf);
//       List<int> sortedRight = sortMerge(rightHalf);
//
//       print("sortedLeft: $sortedLeft ,sortedRight: $sortedRight");
//
//       return merge(sortedLeft, sortedRight);
//     }
//
//     List<int> unsortedArr = numberList;
//     list = sortMerge(unsortedArr);
//     return list;
//   }
//
//
//   List<int> quickSort() {
//     List<int> list = numberList;
//
//     int partition(list, low, high) {
//       int pivot = list[high];
//       int i = low - 1;
//       for (int j = low; j < high; j++) {
//         if (list[j] <= pivot) {
//           i += 1;
//           int temp = list[i];
//           list[i] = list[j];
//           list[j] = temp;
//         }
//       }
//       int temp = list[i + 1];
//       list[i + 1] = list[high];
//       list[high] = temp;
//       return i + 1;
//     }
//
//     void sortQuick(List<int> list, {int low = 0, int? high}) {
//       high ??= list.length - 1;
//       if (low < high) {
//         int pivotIndex = partition(list, low, high);
//         sortQuick(list, low: low, high: pivotIndex - 1);
//         sortQuick(list, low: pivotIndex + 1, high: high);
//       }
//     }
//
//     print("unsorting $list");
//     sortQuick(list);
//     print("sorting $list");
//     return list;
//   }
//
//
//   List<int> countingSort() {
//     List<int> list = numberList;
//
//     int maxVal = list.reduce(max);
//
//     List<int> count = List.filled(maxVal + 1, 0);
//
//     for (int num in list) {
//       count[num] += 1;
//     }
//
//     list.clear();
//
//     for (int i = 0; i < count.length; i++) {
//       while (count[i] > 0) {
//         list.add(i);
//         count[i] -= 1;
//       }
//     }
//
//     return list;
//   }
//
//
//   List<int> radixSort() {
//     List<int> list = numberList;
//     List<List<int>> radixList = List.generate(10,(_) => <int>[]);
//
//     int maxVal = list.reduce(max);
//     int exp = 1;
//     while(maxVal ~/ exp > 0){
//       while(list.isNotEmpty){
//         int val = list.removeLast();
//         int radixIndex = (val ~/ exp )% 10;
//         radixList[radixIndex].add(val);
//       }
//       for(var bucket in radixList){
//         while(bucket.isNotEmpty){
//           int val = bucket.removeLast();
//           list.add(val);
//         }
//       }
//       exp *= 10;
//     }
//
//     return list;
//   }
//
// }
