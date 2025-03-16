import 'package:flutter/material.dart';

import 'widgets/PostDetailContentWidget.dart';

class PostDetailPage extends StatelessWidget {
  final String username;
  final String followers;
  final String postImage;
  final String profileImage;
  final String description;
  final String location;
  final VoidCallback onBack;

  const PostDetailPage({
    super.key,
    required this.username,
    required this.followers,
    required this.postImage,
    required this.profileImage,
    required this.description,
    required this.location,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Status bar
            Container(
              color: const Color(0xFFEF3340),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('9:41',
                      style: TextStyle(
                          color: Colors.white, fontFamily: 'Poppins')),
                  Row(
                    children: [
                      Icon(Icons.signal_cellular_alt,
                          color: Colors.white, size: 16),
                      SizedBox(width: 8),
                      Icon(Icons.wifi, color: Colors.white, size: 16),
                      SizedBox(width: 8),
                      Icon(Icons.battery_full, color: Colors.white, size: 16),
                    ],
                  ),
                ],
              ),
            ),

            // Header with back button and username
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  // Back button
                  GestureDetector(
                    onTap: onBack,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new,
                        color: Colors.black,
                        size: 16,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),

                  // Username and followers
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          username,
                          style: const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            fontFamily: 'Poppins',
                          ),
                        ),
                        Text(
                          '$followers Followers',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 14,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ],
                    ),
                  ),

                  // More options
                  IconButton(
                    icon: const Icon(Icons.more_vert, color: Colors.black),
                    onPressed: () {},
                  ),
                ],
              ),
            ),

            // Post content
            Expanded(
              child: Stack(
                children: [
                  PostDetailContentWidget(
                    postImage: postImage,
                    profileImage: profileImage,
                    description: description,
                    location: location,
                    username: username,
                    useLightTheme: true,
                  ),

                  // Floating action buttons
                  // Positioned(
                  //   bottom: 16,
                  //   right: 16,
                  //   child: Container(
                  //     padding: const EdgeInsets.symmetric(
                  //         horizontal: 16, vertical: 8),
                  //     decoration: BoxDecoration(
                  //       color: Colors.white,
                  //       borderRadius: BorderRadius.circular(24),
                  //       boxShadow: [
                  //         BoxShadow(
                  //           color: Colors.black.withOpacity(0.1),
                  //           blurRadius: 8,
                  //           offset: const Offset(0, 2),
                  //         ),
                  //       ],
                  //     ),
                  //     child: const Row(
                  //       children: [
                  //         // Like button
                  //         Row(
                  //           children: [
                  //             Icon(
                  //               Icons.favorite_border,
                  //               size: 20,
                  //               color: Colors.black,
                  //             ),
                  //             SizedBox(width: 4),
                  //             Text(
                  //               '128',
                  //               style: TextStyle(
                  //                 color: Colors.black,
                  //                 fontSize: 14,
                  //               ),
                  //             ),
                  //           ],
                  //         ),
                  //         SizedBox(width: 16),

                  //         // Share button
                  //         Icon(
                  //           Icons.share,
                  //           size: 20,
                  //           color: Colors.black,
                  //         ),
                  //       ],
                  //     ),
                  //   ),
                  // ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
