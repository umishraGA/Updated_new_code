import 'package:flutter/material.dart';
import 'package:myapp/features/utsav/widgets/UtsavOfferBanner.dart';

class Bannercorousal extends StatefulWidget {
  const Bannercorousal({super.key});

  @override
  State<Bannercorousal> createState() => _BannercorousalState();
}

class _BannercorousalState extends State<Bannercorousal> {
  late final PageController _bannerController;

  final List<String> offerBanners = [
    'assets/images/utsav/banners/offer_banner.png',
    'assets/images/utsav/banners/offer_banner.png',
    'assets/images/utsav/banners/offer_banner.png',
  ];
  
  int _activeBannerIndex = 0;

  @override
  void initState() {
    super.initState();
    // Initialize banner controller with viewport fraction
    _bannerController = PageController(
      viewportFraction:
          0.8, // Smaller value to show more of adjacent banners on both sides
      initialPage: 1000, // Start at a large number for infinite effect
    );
  }

  @override
  void dispose() {
    _bannerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 187, // Slightly reduce height to match image proportion
      margin: const EdgeInsets.only(top: 24, bottom: 8),
      padding: const EdgeInsets.symmetric(
          horizontal: 0), // Remove any horizontal padding
      child: Stack(
        children: [
          // Banner Page View
          PageView.builder(
            controller: _bannerController,
            onPageChanged: (index) {
              setState(() {
                _activeBannerIndex = index % offerBanners.length;
              });
            },
            itemCount: null, // Set to null for infinite scrolling
            padEnds: false, // Remove padding at ends of the list
            pageSnapping: true, // Ensure pages snap into place
            physics: const BouncingScrollPhysics(), // Bouncing effect at ends
            itemBuilder: (context, index) {
              // Calculate the actual index for the current item in our finite list
              final adjustedIndex = index % offerBanners.length;

              return Container(
                margin: const EdgeInsets.symmetric(
                    horizontal: 10), // Adjust margin to show both sides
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
                    imagePath: offerBanners[adjustedIndex],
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
