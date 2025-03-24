import 'package:flutter/material.dart';
import 'package:myapp/features/location/LocationSearchPage.dart';

import '../models/UtsavCategory.dart';
import '../utils/UtsavSetup.dart';
import '../widgets/UtsavCategoryCard.dart';
import '../widgets/UtsavOfferBanner.dart';
import 'UtsavCategoryPage.dart';

class UtsavPage extends StatefulWidget {
  const UtsavPage({super.key});

  @override
  State<UtsavPage> createState() => _UtsavPageState();
}

class _UtsavPageState extends State<UtsavPage> {
  // Controller for banner page view
  late final PageController _bannerController;
  // Active banner index for dots indicator
  int _activeBannerIndex = 0;
  // Flag to track if assets were checked
  bool _assetsChecked = false;

  // Sample categories - you'll replace the image paths later
  final List<UtsavCategory> categories = [
    const UtsavCategory(
      id: '1',
      name: 'Apparel & Fashion',
      imagePath: 'assets/images/utsav/categories/apparel.png',
    ),
    const UtsavCategory(
      id: '2',
      name: 'Ayuvedic & Medicines',
      imagePath: 'assets/images/utsav/categories/ayurvedic.png',
    ),
    const UtsavCategory(
      id: '3',
      name: 'Food & Beverages',
      imagePath: 'assets/images/utsav/categories/food.png',
    ),
    const UtsavCategory(
      id: '4',
      name: 'Apparel & Fashion',
      imagePath: 'assets/images/utsav/categories/apparel.png',
    ),
    const UtsavCategory(
      id: '5',
      name: 'Ayuvedic & Medicines',
      imagePath: 'assets/images/utsav/categories/ayurvedic.png',
    ),
    const UtsavCategory(
      id: '6',
      name: 'Food & Beverages',
      imagePath: 'assets/images/utsav/categories/food.png',
    ),
    const UtsavCategory(
      id: '7',
      name: 'Apparel & Fashion',
      imagePath: 'assets/images/utsav/categories/apparel.png',
    ),
    const UtsavCategory(
      id: '8',
      name: 'Food & Beverages',
      imagePath: 'assets/images/utsav/categories/food.png',
    ),
  ];

  // Sample offer banners - you'll replace the image paths later
  final List<String> offerBanners = [
    'assets/images/utsav/banners/offer_banner.png',
    'assets/images/utsav/banners/offer_banner.png',
    'assets/images/utsav/banners/offer_banner.png',
  ];

  @override
  void initState() {
    super.initState();
    // Initialize banner controller with viewport fraction
    _bannerController = PageController(
      viewportFraction:
          0.8, // Smaller value to show more of adjacent banners on both sides
      initialPage: 1000, // Start at a large number for infinite effect
    );
    // Run asset check after widget is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkUtsavAssets();
    });
  }

  void _checkUtsavAssets() {
    if (!_assetsChecked) {
      UtsavSetup.ensureUtsavSetup();
      setState(() {
        _assetsChecked = true;
      });
    }
  }

  @override
  void dispose() {
    _bannerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      body: RefreshIndicator(
        onRefresh: () async {
          // Pull-to-refresh implementation would go here
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Custom header with search
              _buildTopBar(context),

              // Banner carousel
              _buildBannerCarousel(),

              // Popular categories
              _buildPopularCategories(),

              const SizedBox(height: 16),

              // Categories grid
              _buildCategoriesGrid(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Container(
        decoration: const BoxDecoration(
          color: Color(0xFFE13C40), // Red background
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(18),
            bottomRight: Radius.circular(18),
          ),
        ),
        padding: EdgeInsets.only(
            left: 18,
            right: 18,
            top: 16 +
                MediaQuery.of(context)
                    .padding
                    .top, // Add status bar height padding
            bottom: 22),
        child: Column(
          children: [
            Row(
              children: [
                // Location icon and address
                GestureDetector(
                  onTap: () => _navigateToLocationSearch(context),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.location_on,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Charbag',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 18,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(width: 4),
                          Icon(
                            Icons.arrow_drop_down,
                            color: Colors.white,
                            size: 36,
                          ),
                        ],
                      ),
                      Text(
                        'Mattyari,Lucknow - 226028',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                // Notification bell
                const Icon(
                  Icons.notifications_outlined,
                  color: Colors.white,
                  size: 30,
                ),
                const SizedBox(width: 16),
                // Profile image
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white,
                      width: 2,
                    ),
                  ),
                  child: const CircleAvatar(
                    radius: 24,
                    backgroundImage:
                        AssetImage('assets/images/profile_pic.png'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 8),
              height: 56,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // Search text
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 24),
                      child: Text(
                        "Search For 'Wedding Planner'",
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                  // Search icon
                  Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: Icon(
                      Icons.search,
                      color: Colors.grey[400],
                      size: 34,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ));
  }

  void _navigateToLocationSearch(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const LocationSearchPage(
          currentLocation: 'Mattyari, Lucknow - 226028',
        ),
      ),
    );
  }

  Widget _buildBannerCarousel() {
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

  Widget _buildPopularCategories() {
    return const Padding(
      padding: EdgeInsets.only(
        left: 16.0,
        right: 16.0,
        top: 25.0,
      ),
      child: Text(
        'All Utsav Categories',
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildCategoriesGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1.1,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return UtsavCategoryCard(
            category: categories[index],
            onTap: () {
              // Navigate to category detail page
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => UtsavCategoryPage(
                    category: categories[index],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
