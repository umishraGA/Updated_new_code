import 'package:flutter/material.dart';

/// Generates colored placeholder containers for development and testing
class PlaceholderGenerator {
  /// Generate a banner placeholder with "OFFER" text
  static Widget offerBanner({
    required double width,
    required double height,
    Color? backgroundColor,
    String? text,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            backgroundColor ?? Colors.orange.shade300,
            backgroundColor?.withRed(150) ?? Colors.deepOrange.shade500,
          ],
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Decorative elements
          Positioned(
            top: -20,
            right: -20,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            bottom: -30,
            left: -30,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
            ),
          ),

          // Content
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Transform.rotate(
                angle: -0.1,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade800,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    'THIS WEEK',
                    style: TextStyle(
                      color: Colors.yellow.shade100,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                text ?? 'OFFERS',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 50,
                  letterSpacing: -1,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.red.shade700,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  'EXTRA 10% CASHBACK',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Generate a category placeholder with the category name
  static Widget categoryImage({
    required double width,
    required double height,
    required String categoryName,
    Color? backgroundColor,
  }) {
    // Generate a color based on the category name for consistent colors
    final int nameHash = categoryName.hashCode;
    final color = backgroundColor ??
        Color.fromARGB(
          255,
          100 + (nameHash % 155),
          100 + ((nameHash >> 8) % 155),
          100 + ((nameHash >> 16) % 155),
        );

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Decorative elements
          Positioned(
            top: height * 0.1,
            right: width * 0.1,
            child: Icon(
              _getCategoryIcon(categoryName),
              size: height * 0.3,
              color: Colors.white.withOpacity(0.3),
            ),
          ),

          // Diagonal pattern
          Positioned.fill(
            child: CustomPaint(
              painter: DiagonalStripesPainter(
                color: Colors.white.withOpacity(0.1),
                stripeWidth: 20,
              ),
            ),
          ),

          // Center icon
          Icon(
            _getCategoryIcon(categoryName),
            size: 40,
            color: Colors.white.withOpacity(0.7),
          ),
        ],
      ),
    );
  }

  /// Get an appropriate icon for a category
  static IconData _getCategoryIcon(String categoryName) {
    final normalizedName = categoryName.toLowerCase();

    if (normalizedName.contains('food') ||
        normalizedName.contains('beverage')) {
      return Icons.restaurant;
    } else if (normalizedName.contains('apparel') ||
        normalizedName.contains('fashion')) {
      return Icons.shopping_bag;
    } else if (normalizedName.contains('ayuvedic') ||
        normalizedName.contains('medicine')) {
      return Icons.healing;
    } else if (normalizedName.contains('electronics')) {
      return Icons.devices;
    } else if (normalizedName.contains('book')) {
      return Icons.book;
    } else if (normalizedName.contains('beauty')) {
      return Icons.face;
    } else if (normalizedName.contains('sport')) {
      return Icons.sports_soccer;
    } else {
      return Icons.category;
    }
  }
}

/// Painter for creating diagonal stripes
class DiagonalStripesPainter extends CustomPainter {
  final Color color;
  final double stripeWidth;

  DiagonalStripesPainter({
    required this.color,
    this.stripeWidth = 10,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = stripeWidth
      ..style = PaintingStyle.stroke;

    double lineOffset = -2 * size.width;
    while (lineOffset < size.width + size.height) {
      canvas.drawLine(
        Offset(lineOffset, 0),
        Offset(lineOffset + size.height, size.height),
        paint,
      );
      lineOffset += stripeWidth * 2;
    }
  }

  @override
  bool shouldRepaint(DiagonalStripesPainter oldDelegate) =>
      color != oldDelegate.color || stripeWidth != oldDelegate.stripeWidth;
}
