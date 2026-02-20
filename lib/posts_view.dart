import 'package:flutter/material.dart';

final List<String> imagePaths = [
  'assets/image1.png',
  'assets/image2.png',
  'assets/image3.png',
  'assets/image4.png',
  'assets/image5.png',
  'assets/image6.png',
  'assets/image7.png',
  'assets/image8.png',
  'assets/image9.png',
  'assets/image10.png',
];
class PostsView extends StatelessWidget {
  final String imagePath;

  const PostsView({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}