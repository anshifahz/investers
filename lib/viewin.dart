import 'package:flutter/material.dart';

class Viewin extends StatefulWidget {
  const Viewin({super.key});

  @override
  State<Viewin> createState() => _ViewinState();
}

class _ViewinState extends State<Viewin> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('view request',style: TextStyle(fontSize: 23),),backgroundColor: Colors.blue,),
      body: Center(
        child: Column(
          children: [

          ],
        ),
      ),
    );
  }
}