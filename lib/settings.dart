import 'package:flutter/material.dart';

class Settings extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Settings'), backgroundColor: Colors.pink),
      backgroundColor: Colors.pink,
      body: Center(
        child: Text(
          'Sorry empty pasad ang Settings',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
