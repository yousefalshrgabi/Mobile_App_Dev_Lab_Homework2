import 'package:flutter/material.dart';

class Page2 extends StatelessWidget {
  const Page2({super.key , required this.appbar});
   final String appbar;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text(
            appbar,
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.blueGrey,
        ),
    );
  }
}