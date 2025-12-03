import 'package:flutter/material.dart';
import '../screens/image_view_screen.dart';

class ImageTile extends StatelessWidget {
  final String imageName;
  const ImageTile({super.key, required this.imageName});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ImageViewScreen(imageName: imageName),
          ),
        );
      },
      child: Hero(
        tag: imageName,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Container(
            decoration: BoxDecoration(color: Colors.grey.shade200),
            child: Image.asset("assets/images/$imageName", fit: BoxFit.cover),
          ),
        ),
      ),
    );
  }
}
