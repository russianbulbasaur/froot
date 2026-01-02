import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

class FreezeEventLoop extends StatefulWidget {
  const FreezeEventLoop({super.key});

  @override
  State<FreezeEventLoop> createState() => _FreezeEventLoopState();
}

class _FreezeEventLoopState extends State<FreezeEventLoop> {

  String text = "Click to freeze";

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body:
      Column(mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(onPressed: (){
          update();
        }, child: Text(text))
      ],),);
  }


  void update() {
    scheduleMicrotask((){
      while(true);
    });
    setState(() {

    });
  }
}
