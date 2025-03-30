import 'package:flutter/material.dart';
import 'package:myapp/features/utsav/widgets/UtsavOfferBanner.dart';

class Bannercorousal extends StatefulWidget {
  final List<String>? imagePaths;
  final double height;
  final double viewportFraction;
  final EdgeInsetsGeometry? margin;

  const Bannercorousal({
    super.key,
    this.imagePaths,
    this.height = 187,
    this.viewportFraction = 0.8,
    this.margin,
  });

  @override
  State<Bannercorousal> createState() => _BannercorousalState();
}

class _BannercorousalState extends State<Bannercorousal> {
  late final PageController _bannerController;
  late final List<String> _bannerImages;

  int _activeBannerIndex = 0;

  // Default banner images to use if none are provided
  static const List<String> defaultBanners = [
    'assets/images/utsav/banners/offer_banner.png',
    'assets/images/utsav/banners/offer_banner.png',
    'assets/images/utsav/banners/offer_banner.png',
  ];

  @override
  void initState() {
    super.initState();

    // Use provided images or fall back to defaults
    _bannerImages = widget.imagePaths ?? defaultBanners;

    // Initialize banner controller with viewport fraction
    _bannerController = PageController(
      viewportFraction: widget.viewportFraction,
      initialPage: 1000, // Start at a large number for infinite effect
    );
  }

  @override
  void didUpdateWidget(Bannercorousal oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Update banner images if they change
    if (widget.imagePaths != oldWidget.imagePaths) {
      setState(() {
        _bannerImages = widget.imagePaths ?? defaultBanners;
      });
    }

    // Update viewport fraction if it changes
    if (widget.viewportFraction != oldWidget.viewportFraction) {
      _bannerController.dispose();
      _bannerController = PageController(
        viewportFraction: widget.viewportFraction,
        initialPage: 1000,
      );
    }
  }

  @override
  void dispose() {
    _bannerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.height,
      margin: widget.margin ?? const EdgeInsets.only(top: 24, bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 0),
      child: Stack(
        children: [
          // Banner Page View
          PageView.builder(
            controller: _bannerController,
            onPageChanged: (index) {
              setState(() {
                _activeBannerIndex = index % _bannerImages.length;
              });
            },
            itemCount: null, // Set to null for infinite scrolling
            padEnds: false, // Remove padding at ends of the list
            pageSnapping: true, // Ensure pages snap into place
            physics: const BouncingScrollPhysics(), // Bouncing effect at ends
            itemBuilder: (context, index) {
              // Calculate the actual index for the current item in our finite list
              final adjustedIndex = index % _bannerImages.length;

              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: UtsavOfferBanner(
                    imagePath: _bannerImages[adjustedIndex],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
