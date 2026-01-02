import 'package:flutter/material.dart';
import 'package:froot/freeze_event_loop.dart';
import 'package:froot/my_box_widget.dart';
import 'package:froot/single_child_my_box_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Center(child:Home())
    );
  }
}


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  Color color = Colors.green;

  @override
  void initState() {
    Future.delayed(const Duration(seconds: 2),(){
      color = Colors.cyan;
      setState(() {

      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildMyBoxWidget(color: color,);
  }
}
