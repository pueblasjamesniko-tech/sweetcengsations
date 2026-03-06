class Food {
  final String image;

  Food({required this.image});

  factory Food.fromJson(Map<String, dynamic> json) {
    return Food(image: json['image']);
  }
}
