import 'package:flutter/material.dart';
import 'package:myapp/features/location/LocationSearchPage.dart';
import 'package:myapp/features/postDetail/PostDetailPage.dart';
import 'package:myapp/features/postDetail/TestDescriptionPage.dart';
import 'package:myapp/features/story/StoryModel.dart';

import 'PostCardWidget.dart';
import 'StoryCardWidget.dart';
import 'TabBarWidget.dart';

class SocialFeedWidget extends StatelessWidget {
  final ScrollController scrollController;

  const SocialFeedWidget({
    super.key,
    required this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    // Sample posts data with explicit typing
    final List<Map<String, Object>> posts = [
      {
        'profileImage': 'assets/images/shopping.svg',
        'username': 'Happening Bazar',
        'date': '25 Jan 2025 9:48 am',
        'description':
            'Announcing our biggest sale of the year! 🎉 Starting tomorrow, enjoy up to 70% off on all fashion items, accessories, and home decor. This limited-time event features exclusive collections and one-of-a-kind pieces that you won\'t find anywhere else. Members get early access starting at midnight, plus additional discounts and free shipping on all orders. Don\'t miss this opportunity to refresh your wardrobe and home with the latest trends at unbeatable prices. Save the date and set your alarms—the best items always sell out fast!',
        'postImage': 'assets/images/post_image.png',
        'likes': 23,
        'comments': 36,
      },
      {
        'profileImage': 'assets/images/story_logo1.png',
        'username': 'User One',
        'date': '24 Jan 2025 8:30 am',
        'description':
            'Just unboxed the latest tech gadget everyone\'s been talking about! After months of anticipation, I finally got my hands on this amazing device. The design is sleek, the performance is lightning-fast, and the camera quality exceeds all expectations. Setting it up was incredibly intuitive, and I\'m already discovering features that weren\'t mentioned in any of the reviews. If you\'re on the fence about getting one, I highly recommend taking the plunge. This will definitely change how you work and play. #NewTech #ProductReview #TechEnthusiast',
        'postImage': 'assets/images/story_image1.png',
        'likes': 157,
        'comments': 42,
      },
      {
        'profileImage': 'assets/images/story_logo2.png',
        'username': 'User Two',
        'date': '23 Jan 2025 7:15 pm',
        'description':
            'Had an amazing day exploring the city. The views were breathtaking!',
        'postImage': 'assets/images/story_image2.png',
        'likes': 88,
        'comments': 15,
      },
      {
        'profileImage': 'assets/images/story_logo3.png',
        'username': 'User Three',
        'date': '22 Jan 2025 2:20 pm',
        'description': 'New project coming soon! Stay tuned for updates...',
        'postImage': 'assets/images/story_image3.png',
        'likes': 203,
        'comments': 54,
      },
      {
        'profileImage': 'assets/images/shopping.svg',
        'username': 'Happening Bazar',
        'date': '21 Jan 2025 11:30 am',
        'description':
            'Special promotion for this weekend only! Don\'t miss out!',
        'postImage': 'assets/images/post_image.png',
        'likes': 45,
        'comments': 12,
      },
    ];

    return ListView(
      controller: scrollController,
      padding: const EdgeInsets.only(
          bottom: 120), // Increase bottom padding for the floating nav bar
      children: [
        // Top bar with location and profile
        _buildTopBar(context),

        // Stories row
        _buildStoriesRow(context),

        // Tab bar (For you / Following)
        const TabBarWidget(),

        // Multiple posts
        ...posts.map((post) => PostCardWidget(
              profileImage: post['profileImage'] as String,
              username: post['username'] as String,
              date: post['date'] as String,
              description: post['description'] as String,
              postImage: post['postImage'] as String,
              likes: post['likes'] as int,
              comments: post['comments'] as int,
              onTap: () => _navigateToPostDetail(context, post),
            )),
      ],
    );
  }

  void _navigateToPostDetail(BuildContext context, Map<String, Object> post) {
    // Save current scroll position before navigating
    final currentScrollPosition = scrollController.position.pixels;

    // Create a callback function to restore scroll position
    void onBack() {
      Navigator.of(context).pop();
      // Restore scroll position after returning
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (scrollController.hasClients) {
          scrollController.jumpTo(currentScrollPosition);
        }
      });
    }

    // Navigate using direct route for better control over the back navigation
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => PostDetailPage(
          username: post['username'] as String,
          followers: '15k',
          postImage: post['postImage'] as String,
          profileImage: post['profileImage'] as String,
          description: post['description'] as String,
          location: 'Location',
          onBack: onBack,
        ),
      ),
    );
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

  Widget _buildTopBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 18, right: 18, top: 16, bottom: 22),
      child: Row(
        children: [
          // Location icon and address
          GestureDetector(
            onTap: () => _navigateToLocationSearch(context),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF426DB3).withOpacity(0.23),
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Icon(
                Icons.location_on,
                color: Color(0xFF426DB3),
                size: 24,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      'John Doe',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Image.asset(
                      'assets/images/down_arrow.png',
                      width: 13,
                      height: 9,
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () => _navigateToLocationSearch(context),
                  child: const Text(
                    'Mattyari, Lucknow - 226028',
                    style: TextStyle(
                      color: Color(0xFF909090),
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Test Description Button
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const TestDescriptionPage(),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              minimumSize: const Size(30, 30),
            ),
            child: const Text('Test', style: TextStyle(fontSize: 12)),
          ),
          const SizedBox(width: 5),
          // Notification bell
          const Icon(
            Icons.notifications,
            color: Color(0xFF426DB3),
            size: 25,
          ),
          const SizedBox(width: 10),
          // Profile image
          const CircleAvatar(
            radius: 18,
            backgroundImage: AssetImage('assets/images/profile_pic.png'),
          ),
        ],
      ),
    );
  }

  Widget _buildStoriesRow(BuildContext context) {
    final storyGroups = StoryGroup.getDemoStoryGroups();

    return Container(
      height: 218,
      margin: const EdgeInsets.only(bottom: 16),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 4),
        physics:
            const ClampingScrollPhysics(), // Prevent parent scroll interference
        itemCount: storyGroups.length,
        itemBuilder: (context, index) {
          return StoryCardWidget(
            storyGroup: storyGroups[index],
            groupIndex: index,
          );
        },
      ),
    );
  }
}
