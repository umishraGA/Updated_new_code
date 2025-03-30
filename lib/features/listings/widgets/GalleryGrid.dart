import 'package:flutter/material.dart';

class GalleryGrid extends StatelessWidget {
  final List<String>? images;

  const GalleryGrid({
    super.key,
    this.images,
  });

  @override
  Widget build(BuildContext context) {
    // Sample gallery images - used if no images are provided
    final List<String> galleryImages = images ??
        [
          'assets/images/listings/items/food_image.png',
          'assets/images/listings/items/food_image.png',
          'assets/images/listings/items/food_image.png',
          'assets/images/listings/items/food_image.png',
          'assets/images/listings/items/food_image.png',
          'assets/images/listings/items/food_image.png',
          'assets/images/listings/items/food_image.png',
          'assets/images/listings/items/food_image.png',
        ];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1,
        ),
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: galleryImages.length,
        itemBuilder: (BuildContext context, int index) {
          return _buildGalleryItem(
            galleryImages[index],
            index: index,
            context: context,
          );
        },
      ),
    );
  }

  Widget _buildGalleryItem(
    String imagePath, {
    required int index,
    required BuildContext context,
  }) {
    return GestureDetector(
      onTap: () {
        // Handle image tap - show full screen view
        _showFullScreenImage(context, imagePath, index);
      },
      child: Hero(
        tag: 'gallery_$index',
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            imagePath,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  void _showFullScreenImage(BuildContext context, String imagePath, int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => _FullScreenImageView(
          imagePath: imagePath,
          heroTag: 'gallery_$index',
        ),
      ),
    );
  }
}

class _FullScreenImageView extends StatelessWidget {
  final String imagePath;
  final String heroTag;

  const _FullScreenImageView({
    required this.imagePath,
    required this.heroTag,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            // Full screen image with hero animation
            Center(
              child: Hero(
                tag: heroTag,
                child: InteractiveViewer(
                  minScale: 0.5,
                  maxScale: 3.0,
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),

            // Close button
            Positioned(
              top: 16,
              left: 16,
              child: IconButton(
                icon: const Icon(
                  Icons.close,
                  color: Colors.white,
                  size: 28,
                ),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
