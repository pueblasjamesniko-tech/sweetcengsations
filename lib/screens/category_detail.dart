import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class CategoryDetail extends StatefulWidget {
  final String category;

  CategoryDetail({required this.category});

  @override
  _CategoryDetailState createState() => _CategoryDetailState();
}

class _CategoryDetailState extends State<CategoryDetail> {
  late Future<List<String>> futureImages;
  final int numberOfImages = 10; // how many images to show in grid

  @override
  void initState() {
    super.initState();
    futureImages = fetchCategoryImages(widget.category);
  }

  // Fetch multiple images by calling the API multiple times
  Future<List<String>> fetchCategoryImages(String category) async {
    List<String> images = [];

    for (int i = 0; i < numberOfImages; i++) {
      final response = await http.get(
        Uri.parse("https://foodish-api.com/api/images/$category"),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        images.add(data['image']); // single string URL
      } else {
        throw Exception("Failed to load image");
      }
    }

    return images;
  }

  // Refresh images
  void refreshImages() {
    setState(() {
      futureImages = fetchCategoryImages(widget.category);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink,
      appBar: AppBar(
        title: Text(widget.category.toUpperCase()),
        backgroundColor: Colors.pink,
        actions: [
          IconButton(
            icon: Icon(Icons.refresh, color: Colors.white),
            onPressed: refreshImages,
          ),
        ],
      ),
      body: FutureBuilder<List<String>>(
        future: futureImages,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(color: Colors.white),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                "Error loading images",
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          final images = snapshot.data!;

          return GridView.builder(
            padding: EdgeInsets.all(8),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemCount: images.length,
            itemBuilder: (context, index) {
              return Image.network(images[index], fit: BoxFit.cover);
            },
          );
        },
      ),
    );
  }
}
