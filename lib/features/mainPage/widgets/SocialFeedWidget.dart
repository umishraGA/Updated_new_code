import 'package:flutter/material.dart';
import 'package:myapp/features/postDetail/PostDetailPage.dart';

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
    return ListView(
      controller: scrollController,
      padding: const EdgeInsets.only(
          bottom: 80), // Add bottom padding for the floating nav bar
      children: [
        // Top bar with location and profile
        _buildTopBar(context),

        // Stories row
        _buildStoriesRow(context),

        // Tab bar (For you / Following)
        const TabBarWidget(),

        // Post
        PostCardWidget(
          profileImage: 'assets/images/story_image1.png',
          username: 'Happening Bazar',
          date: '25 Jan 2025 9:48 am',
          description:
              'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum.',
          postImage: 'assets/images/post_image.png',
          likes: 23,
          comments: 36,
          onTap: () => _navigateToPostDetail(context),
        ),

        // More posts would go here
      ],
    );
  }

  void _navigateToPostDetail(BuildContext context) {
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
          username: 'Happening Bazar',
          followers: '15k',
          postImage: 'assets/images/post_image.png',
          profileImage: 'assets/images/star_icon.svg',
          description:
              'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum.',
          location: 'Location',
          onBack: onBack,
        ),
      ),
    );

    // Alternative using named route (commented out)
    /*
    Navigator.of(context).pushNamed(
      RouteManager.postDetailPage,
      arguments: {
        'username': 'Happening Bazar',
        'followers': '15k',
        'postImage': 'assets/images/post_image.png',
        'profileImage': 'assets/images/star_icon.svg',
        'description': 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum.',
        'location': 'Location',
        'onBack': onBack,
      },
    );
    */
  }

  Widget _buildTopBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          // Location icon and address
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.location_on,
              color: Colors.blue,
              size: 20,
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
                      'John Doe',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Icon(
                      Icons.keyboard_arrow_down,
                      size: 16,
                    ),
                  ],
                ),
                Text(
                  'Mattyari, Lucknow - 226028',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          // Notification bell
          Container(
            padding: const EdgeInsets.all(8),
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.notifications,
              color: Colors.blue,
              size: 20,
            ),
          ),
          // Profile image
          const CircleAvatar(
            radius: 18,
            backgroundImage:
                AssetImage('assets/images/profile_placeholder.png'),
          ),
        ],
      ),
    );
  }

  Widget _buildStoriesRow(BuildContext context) {
    return Container(
      height: 150,
      margin: const EdgeInsets.only(bottom: 16),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        physics:
            const ClampingScrollPhysics(), // Prevent parent scroll interference
        children: const [
          StoryCardWidget(
            storyImage: 'assets/images/story_image1.png',
            logoImage: 'assets/images/story_image1.png',
          ),
          StoryCardWidget(
            storyImage: 'assets/images/story_image2.png',
            logoImage: 'assets/images/story_image2.png',
          ),
          StoryCardWidget(
            storyImage: 'assets/images/story_image3.png',
            logoImage: 'assets/images/story_image3.png',
          ),
          StoryCardWidget(
            storyImage: 'assets/images/story_image1.png',
            logoImage: 'assets/images/star_icon.svg',
          ),
        ],
      ),
    );
  }
}
