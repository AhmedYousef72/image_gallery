import 'package:flutter/material.dart';
import 'package:image_gallery/theme/theme_provider.dart';
import 'package:provider/provider.dart';
import '../widgets/image_tile.dart';

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  final List<String> imageNames = const [
    "dog.jpg",
    "mountain.jpg",
    "house.jpg",
    "space.jpg",
    "sydney.jpg",
    "umberalla.jpg",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Image Gallery",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              Provider.of<ThemeProvider>(context).isDark
                  ? Icons.dark_mode
                  : Icons.light_mode,
            ),
            onPressed: () {
              Provider.of<ThemeProvider>(context, listen: false).toggleTheme();
            },
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          physics: const BouncingScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.85,
          ),
          itemCount: imageNames.length,
          itemBuilder: (context, index) {
            return ImageTile(imageName: imageNames[index]);
          },
        ),
      ),
    );
  }
}
