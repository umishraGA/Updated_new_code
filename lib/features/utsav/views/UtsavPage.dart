import 'package:flutter/material.dart';

import '../models/UtsavCategory.dart';
import '../utils/UtsavSetup.dart';
import '../views/UtsavCategoryPage.dart';
import '../widgets/UtsavCategoryCard.dart';
import '../widgets/UtsavOfferBanner.dart';

class UtsavPage extends StatefulWidget {
  const UtsavPage({super.key});

  @override
  State<UtsavPage> createState() => _UtsavPageState();
}

class _UtsavPageState extends State<UtsavPage> {
  // Controller for banner page view
  final PageController _bannerController = PageController();
  // Active banner index for dots indicator
  int _activeBannerIndex = 0;
  // Flag to track if assets were checked
  bool _assetsChecked = false;

  // Sample categories - you'll replace the image paths later
  final List<UtsavCategory> categories = [
    UtsavCategory(
      id: '1',
      name: 'Apparel & Fashion',
      imagePath: 'assets/images/utsav/categories/apparel.png',
    ),
    UtsavCategory(
      id: '2',
      name: 'Ayuvedic & Medicines',
      imagePath: 'assets/images/utsav/categories/ayurvedic.png',
    ),
    UtsavCategory(
      id: '3',
      name: 'Food & Beverages',
      imagePath: 'assets/images/utsav/categories/food.png',
    ),
    UtsavCategory(
      id: '4',
      name: 'Apparel & Fashion',
      imagePath: 'assets/images/utsav/categories/apparel.png',
    ),
    UtsavCategory(
      id: '5',
      name: 'Ayuvedic & Medicines',
      imagePath: 'assets/images/utsav/categories/ayurvedic.png',
    ),
    UtsavCategory(
      id: '6',
      name: 'Food & Beverages',
      imagePath: 'assets/images/utsav/categories/food.png',
    ),
    UtsavCategory(
      id: '7',
      name: 'Apparel & Fashion',
      imagePath: 'assets/images/utsav/categories/apparel.png',
    ),
    UtsavCategory(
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
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Show warning if assets need checking
            if (!_assetsChecked)
              UtsavSetup.missingAssetsWarning(
                onCheckPressed: () => _checkUtsavAssets(),
              ),

            // Custom top bar with search bar
            _buildTopBarWithSearch(context),

            // Content area
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Banner carousel - fixed height container
                    Container(
                      height: 180,
                      margin: const EdgeInsets.only(top: 16),
                      child: Stack(
                        children: [
                          // Banner Page View
                          PageView.builder(
                            controller: _bannerController,
                            onPageChanged: (index) {
                              setState(() {
                                _activeBannerIndex = index;
                              });
                            },
                            itemCount: offerBanners.length,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 16),
                                child: UtsavOfferBanner(
                                  imagePath: offerBanners[index],
                                ),
                              );
                            },
                          ),

                          // Dots indicator
                          Positioned(
                            bottom: 10,
                            left: 0,
                            right: 0,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(
                                offerBanners.length,
                                (index) => Container(
                                  width: 8,
                                  height: 8,
                                  margin:
                                      const EdgeInsets.symmetric(horizontal: 4),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: _activeBannerIndex == index
                                        ? const Color(0xFFE13C40)
                                        : Colors.grey.withOpacity(0.5),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Categories section
                    const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Text(
                        'All Utsav Categories',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    // Categories grid
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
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
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Combined top bar with search bar
  Widget _buildTopBarWithSearch(BuildContext context) {
    return Container(
      color: const Color(0xFFE13C40), // Red background
      child: Column(
        children: [
          // Top bar with user info
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
            child: Row(
              children: [
                // Location icon with background
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.location_on,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 14),

                // Name and location
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            'John Doe',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(width: 2),
                          Icon(
                            Icons.arrow_drop_down,
                            color: Colors.white,
                            size: 28,
                          ),
                        ],
                      ),
                      SizedBox(height: 1),
                      Text(
                        'Mattyari,Lucknow - 226028',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),

                // Notification bell
                const Padding(
                  padding: EdgeInsets.only(right: 16, left: 8),
                  child: SizedBox(
                    width: 28,
                    height: 28,
                    child: Icon(
                      Icons.notifications_outlined,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                ),

                // Profile picture
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white,
                      width: 2,
                    ),
                  ),
                  child: const CircleAvatar(
                    radius: 22,
                    backgroundImage:
                        AssetImage('assets/images/profile_pic.png'),
                    backgroundColor: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          // Search bar - extends below the red background
          Container(
            margin: const EdgeInsets.fromLTRB(24, 0, 24, 30),
            height: 56,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 1),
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
                      'Search Voucher',
                      style: TextStyle(
                        color: Colors.grey[500],
                        fontSize: 16,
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
                    size: 24,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
