import 'package:flutter/material.dart';

class ImageViewScreen extends StatelessWidget {
  final String imageName;
  const ImageViewScreen({super.key, required this.imageName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: Center(
        child: Hero(
          tag: imageName,
          child: InteractiveViewer(
            child: Image.asset("assets/images/$imageName", fit: BoxFit.contain),
          ),
        ),
      ),
    );
  }
}
