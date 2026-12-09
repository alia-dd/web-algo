import '../global/global_var.dart';
import '../services/api_service.dart';
import 'package:fluttertoast/fluttertoast.dart';

class DataGetter{

  Future<void> loadAlgorithms() async {
    try {
      final data = await ApiService.getSortingAlgorithms();
      algorithms = data;
    } catch (e) {
      print("Error: $e");
      Fluttertoast.showToast(
        msg: "Error loading data: $e",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );
    }
  }
}