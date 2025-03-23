import 'package:flutter/material.dart';

import '../models/UtsavCategory.dart';
import '../utils/PlaceholderGenerator.dart';
import 'AssetImageCache.dart';

class UtsavCategoryCard extends StatelessWidget {
  final UtsavCategory category;
  final VoidCallback onTap;

  const UtsavCategoryCard({
    super.key,
    required this.category,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Debug print to verify the image path
    print(
        'Building category card for: ${category.name} with image: ${category.imagePath}');

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Background color in case image is transparent
              Container(color: Colors.grey[300]),

              // Category image with fallback
              _buildCategoryImage(),

              // Gradient overlay for text visibility
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.5),
                      Colors.black.withOpacity(0.9),
                    ],
                    stops: const [0.2, 0.8, 1.0],
                  ),
                ),
              ),

              // Category name and arrow icon
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          category.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.arrow_forward,
                          color: Colors.black87,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryImage() {
    if (category.imagePath.startsWith('assets/')) {
      // For asset images
      print('Loading asset image: ${category.imagePath}');
      return SizedBox.expand(
        child: AssetImageCache(
          assetPath: category.imagePath,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            print('Error loading image: ${category.imagePath} - Error: $error');
            return _buildPlaceholder();
          },
        ),
      );
    } else {
      // For non-asset images or when image doesn't exist
      print(
          'Using placeholder for non-asset image path: ${category.imagePath}');
      return _buildPlaceholder();
    }
  }

  Widget _buildPlaceholder() {
    return SizedBox.expand(
      child: PlaceholderGenerator.categoryImage(
        width: double.infinity,
        height: double.infinity,
        categoryName: category.name,
      ),
    );
  }
}
