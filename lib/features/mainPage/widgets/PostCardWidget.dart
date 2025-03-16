import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../comments/comments.dart';

class PostCardWidget extends StatelessWidget {
  final String profileImage;
  final String username;
  final String date;
  final String description;
  final String postImage;
  final int likes;
  final int comments;
  final Function()? onTap;

  const PostCardWidget({
    super.key,
    required this.profileImage,
    required this.username,
    required this.date,
    required this.description,
    required this.postImage,
    required this.likes,
    required this.comments,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Generate a unique post ID based on the post image
    final String postId = postImage.hashCode.toString();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Post header with profile info
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Profile image
              CircleAvatar(
                radius: 24,
                backgroundColor: const Color(0xFFEF3340),
                child: profileImage.endsWith('.svg')
                    ? SvgPicture.asset(
                        profileImage,
                        width: 20,
                        height: 20,
                        colorFilter: const ColorFilter.mode(
                          Colors.white,
                          BlendMode.srcIn,
                        ),
                      )
                    : const Icon(
                        Icons.shopping_cart,
                        color: Colors.white,
                        size: 20,
                      ),
              ),
              const SizedBox(width: 12),
              // Username and date
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      username,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        fontFamily: 'Poppins',
                      ),
                    ),
                    Text(
                      date,
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 12,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ],
                ),
              ),
              // Follow button
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: theme.colorScheme.primary,
                  side: BorderSide(color: theme.colorScheme.primary),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
                child: const Text(
                  'Follow',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
              // More options
              IconButton(
                icon: const Icon(Icons.more_vert),
                onPressed: () {},
              ),
            ],
          ),
        ),

        // Post description
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            description,
            style: const TextStyle(
              fontSize: 14,
              fontFamily: 'Poppins',
            ),
          ),
        ),

        // "more" text
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Text(
            'more',
            style: TextStyle(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.bold,
              fontFamily: 'Poppins',
            ),
          ),
        ),

        // Post image - Wrapped with GestureDetector to handle tap
        const SizedBox(height: 8),
        GestureDetector(
          onTap: onTap,
          child: Image.asset(
            postImage,
            fit: BoxFit.cover,
            width: double.infinity,
            height: 300,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: double.infinity,
                height: 300,
                color: Colors.grey.shade200,
                child: const Center(
                  child: Icon(Icons.image_not_supported,
                      size: 50, color: Colors.grey),
                ),
              );
            },
          ),
        ),

        // Post actions (like, comment, share)
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Like button
              Row(
                children: [
                  Icon(
                    Icons.favorite,
                    color: theme.colorScheme.primary,
                    size: 24,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    likes.toString(),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      fontFamily: 'Poppins',
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),

              // Comment button - Updated to use CommentsBottomSheet
              GestureDetector(
                onTap: () => CommentsBottomSheet.show(context, postId),
                child: Row(
                  children: [
                    const Icon(
                      Icons.chat_bubble_outline,
                      size: 24,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      comments.toString(),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),

              // Share button
              const Icon(
                Icons.send,
                size: 24,
              ),

              const Spacer(),

              // Bookmark button
              const Icon(
                Icons.bookmark_border,
                size: 24,
              ),
            ],
          ),
        ),
        const Divider(height: 1),
      ],
    );
  }
}
