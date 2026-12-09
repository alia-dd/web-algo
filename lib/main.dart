import 'package:algorithm_visualizer/theme/theme_provider.dart';
import 'package:algorithm_visualizer/utility/loading_dialog.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../pages/home.dart';
import '../methods/dataGetter.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final DataGetter dataGetter = DataGetter();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final startTime = DateTime.now();

    await dataGetter.loadAlgorithms();

    final elapsed = DateTime.now().difference(startTime);
    const minDuration = Duration(seconds: 2);

    if (elapsed < minDuration) {
      await Future.delayed(minDuration - elapsed);
    }

    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: Provider.of<ThemeProvider>(context).themeData,
      home: _isLoading
          ?  Scaffold(
        body:LottiePage(),
      )
          : const Home(),
    );
  }
}
