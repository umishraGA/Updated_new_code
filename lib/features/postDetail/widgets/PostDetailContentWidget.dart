import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PostDetailContentWidget extends StatelessWidget {
  final String postImage;
  final String profileImage;
  final String description;
  final String location;
  final String username;
  final bool useLightTheme;

  const PostDetailContentWidget({
    super.key,
    required this.postImage,
    required this.profileImage,
    required this.description,
    required this.location,
    required this.username,
    this.useLightTheme = false,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = useLightTheme ? Colors.black : Colors.white;
    final backgroundColor = useLightTheme ? Colors.white : Colors.black;
    final errorColor =
        useLightTheme ? Colors.grey.shade200 : Colors.grey.shade800;
    final subtitleColor =
        useLightTheme ? Colors.grey.shade600 : Colors.white.withOpacity(0.7);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Post image
          Image.asset(
            postImage,
            width: double.infinity,
            height: 400,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: double.infinity,
                height: 400,
                color: errorColor,
                child: const Center(
                  child: Icon(Icons.image_not_supported,
                      size: 50, color: Colors.grey),
                ),
              );
            },
          ),

          // Brand info
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Logo
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: useLightTheme
                        ? Border.all(color: Colors.grey.shade300)
                        : null,
                  ),
                  child: Center(
                    child: profileImage.endsWith('.svg')
                        ? SvgPicture.asset(
                            profileImage,
                            width: 32,
                            height: 32,
                            colorFilter: const ColorFilter.mode(
                              Color(0xFFEF3340),
                              BlendMode.srcIn,
                            ),
                          )
                        : Image.asset(
                            profileImage,
                            width: 32,
                            height: 32,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(Icons.store,
                                  color: Color(0xFFEF3340));
                            },
                          ),
                  ),
                ),
                const SizedBox(width: 16),

                // Brand name and location
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Brand Name',
                      style: TextStyle(
                        color: textColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        fontFamily: 'Poppins',
                      ),
                    ),
                    Text(
                      location,
                      style: TextStyle(
                        color: subtitleColor,
                        fontSize: 14,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Description
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              description,
              style: TextStyle(
                color: textColor,
                fontSize: 16,
                fontFamily: 'Poppins',
              ),
            ),
          ),

          // "more" text
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              'more',
              style: TextStyle(
                color: Color(0xFFEF3340),
                fontWeight: FontWeight.bold,
                fontSize: 16,
                fontFamily: 'Poppins',
              ),
            ),
          ),

          // Add some space at the bottom
          const SizedBox(height: 100),
        ],
      ),
    );
  }
}
