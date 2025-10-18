import 'package:flutter/material.dart';
import 'package:flutter_application_1/Basket.dart';
import 'package:flutter_application_1/app_drawer.dart';
import 'profile_page.dart';
import 'package:flutter_application_1/NewsstandPage.dart';
import 'package:flutter_application_1/info.dart';
import 'package:flutter_application_1/shop.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Grocery App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Grocery App'),
      routes: {
        '/shop': (context) => Shop(),
        '/newsstand': (context) => const Newsstandpage(),
        '/info': (context) => const Info(),
        '/profile': (context) => ProfilePage(),
        '/basket': (context) => const BasketPage(),
      },
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      drawer: const AppDrawer(),
      body: const Center(
        child: Text('Welcome to Grocery App!', style: TextStyle(fontSize: 20)),
      ),
    );
  }
}
