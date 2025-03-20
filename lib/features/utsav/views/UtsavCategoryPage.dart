import 'package:flutter/material.dart';

import '../models/UtsavCategory.dart';
import '../widgets/AssetImageCache.dart';

class UtsavCategoryPage extends StatelessWidget {
  final UtsavCategory category;

  const UtsavCategoryPage({
    super.key,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(category.name),
        backgroundColor: const Color(0xFFE13C40),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Category header with image
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[300],
              ),
              child: _buildCategoryHeaderImage(),
            ),

            // Category description
            if (category.description != null)
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  category.description!,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black87,
                  ),
                ),
              ),

            // Placeholder content
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.store_outlined,
                      size: 80,
                      color: Colors.grey[400],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No items in ${category.name} yet',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Check back later for updates',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryHeaderImage() {
    if (category.imagePath.startsWith('assets/')) {
      print('Loading category header image: ${category.imagePath}');
      return AssetImageCache(
        assetPath: category.imagePath,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          print(
              'Error loading category header image: ${category.imagePath} - Error: $error');
          return _buildPlaceholderHeader();
        },
      );
    } else {
      print('Using placeholder for category header: ${category.imagePath}');
      return _buildPlaceholderHeader();
    }
  }

  Widget _buildPlaceholderHeader() {
    return Container(
      color: const Color(0xFFE13C40).withOpacity(0.8),
      width: double.infinity,
      height: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background pattern
          Positioned.fill(
            child: CustomPaint(
              painter: GridPatternPainter(
                color: Colors.white.withOpacity(0.1),
                lineWidth: 2,
                spacing: 20,
              ),
            ),
          ),

          // Category name
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                _getCategoryIcon(),
                size: 50,
                color: Colors.white,
              ),
              const SizedBox(height: 16),
              Text(
                category.name.toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ],
      ),
    );
  }

  IconData _getCategoryIcon() {
    final normalizedName = category.name.toLowerCase();

    if (normalizedName.contains('food') ||
        normalizedName.contains('beverage')) {
      return Icons.restaurant;
    } else if (normalizedName.contains('apparel') ||
        normalizedName.contains('fashion')) {
      return Icons.shopping_bag;
    } else if (normalizedName.contains('ayuvedic') ||
        normalizedName.contains('medicine')) {
      return Icons.healing;
    } else {
      return Icons.category;
    }
  }
}

class GridPatternPainter extends CustomPainter {
  final Color color;
  final double lineWidth;
  final double spacing;

  GridPatternPainter({
    required this.color,
    this.lineWidth = 1.0,
    this.spacing = 10.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = lineWidth
      ..style = PaintingStyle.stroke;

    // Draw horizontal lines
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }

    // Draw vertical lines
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
  }

  @override
  bool shouldRepaint(GridPatternPainter oldDelegate) =>
      color != oldDelegate.color ||
      lineWidth != oldDelegate.lineWidth ||
      spacing != oldDelegate.spacing;
}
