import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/food_model.dart';

class Home extends StatefulWidget {
  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late Future<Food> futureFood;

  @override
  void initState() {
    super.initState();
    futureFood = ApiService.fetchFood();
  }

  void refreshFood() {
    setState(() {
      futureFood = ApiService.fetchFood();
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Food>(
      future: futureFood,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator(color: Colors.pink));
        }

        if (snapshot.hasError) {
          return Center(
            child: Text(
              "Error loading food image",
              style: TextStyle(color: Colors.pink),
            ),
          );
        }

        final food = snapshot.data!;

        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(food.image, height: 250),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: refreshFood,
                child: Text("Refresh Food"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
