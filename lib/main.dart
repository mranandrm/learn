import 'package:flutter/material.dart';
import 'package:learn/screens/CallExamplePage.dart';
import 'package:learn/screens/CallLogScreen.dart';
import 'package:learn/screens/ContactsListScreen.dart';
import 'package:learn/screens/DeliveryMapScreen.dart';
import 'package:learn/screens/HomeScreen2.dart';
import 'package:learn/screens/ImagePickerExample.dart';
import 'package:provider/provider.dart';
import 'package:learn/provider/Counter.dart';
import 'package:learn/screens/HomeScreen.dart';

import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: ".env");

  // runApp(const MyApp());
  runApp(
    ChangeNotifierProvider(
      create: (_) => Counter(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // home: const HomeScreen(title: 'Home'),
      home: CallLogScreen(),
    );
  }
}
