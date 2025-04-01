import 'package:flutter/material.dart';
import 'package:myapp/features/common/widgets/BannerCorousal.dart';
import 'package:myapp/features/utsav/widgets/AppHeader.dart';

class AartiChalisaScreen extends StatefulWidget {
  const AartiChalisaScreen({super.key});

  @override
  State<AartiChalisaScreen> createState() => _AartiChalisaScreenState();
}

class _AartiChalisaScreenState extends State<AartiChalisaScreen> {
  final List<Map<String, String>> _deities = [
    {
      'name': 'Hanuman Ji',
      'image': 'assets/images/spiritual/aarti.png',
    },
    {
      'name': 'Shri Ram Ji',
      'image': 'assets/images/spiritual/aarti.png',
    },
    {
      'name': 'Kali Maa',
      'image': 'assets/images/spiritual/aarti.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            const AppHeader(title: 'Aarti & Chalisa'),

            // Main content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Ram Navami Banner
                    const Bannercorousal(
                      imagePaths: [
                        'assets/images/spiritual/ram_navmi.png',
                        'assets/images/spiritual/ram_navmi.png',
                        'assets/images/spiritual/ram_navmi.png',
                      ],
                      height: 160,
                      // viewportFraction: 0.93,
                      margin: EdgeInsets.symmetric(horizontal: 16),
                    ),

                    const SizedBox(height: 24),

                    // Deity Grid
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 0.8,
                        ),
                        itemCount: _deities.length,
                        itemBuilder: (context, index) {
                          return _buildDeityCard(
                            _deities[index]['name'] ?? '',
                            _deities[index]['image'] ?? '',
                          );
                        },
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

  Widget _buildDeityCard(String name, String imagePath) {
    return GestureDetector(
      onTap: () {
        // Navigate to deity detail screen
      },
      child: Column(
        children: [
          // Image container with red ribbon
          Stack(
            children: [
              // Yellow background container
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF2D1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Name
          Text(
            name,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
