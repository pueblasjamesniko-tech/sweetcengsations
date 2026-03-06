import 'package:flutter/material.dart';
import './category_detail.dart';

class Categories extends StatelessWidget {
  final List<String> foods = [
    "burger",
    "pizza",
    "pasta",
    "biryani",
    "rice",
    "dosa",
    "samosa",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink,
      body: ListView.builder(
        itemCount: foods.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(
              foods[index].toUpperCase(),
              style: TextStyle(color: Colors.white),
            ),
            trailing: Icon(Icons.arrow_forward, color: Colors.white),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CategoryDetail(category: foods[index]),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
