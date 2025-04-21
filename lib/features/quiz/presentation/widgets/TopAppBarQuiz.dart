import 'package:flutter/material.dart';

class TopAppBarQuiz extends StatelessWidget {
  const TopAppBarQuiz({
    super.key,
    this.onBack,
    this.coins = "370",
    this.title,
    this.useDarkTheme = false,
  });

  final VoidCallback? onBack;
  final String coins;
  final String? title;
  final bool useDarkTheme;

  @override
  Widget build(BuildContext context) {
    final Color textColor = useDarkTheme ? Colors.white : Colors.black;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.transparent, // Light blue color from the screenshot
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(18),
          bottomRight: Radius.circular(18),
        ),
      ),
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16 +
            MediaQuery.of(context).padding.top, // Add status bar height padding
        bottom: 16,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Back button
          Row(
            children: [
              GestureDetector(
                onTap: onBack ?? () => Navigator.of(context).pop(),
                child: Icon(
                  Icons.arrow_back_ios,
                  color: textColor,
                  size: 28,
                ),
              ),

              const SizedBox(width: 12),

              // Title
              Text(
                title ?? "Quiz",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: textColor,
                ),
              ),
            ],
          ),
          // Coin display and profile
          Row(
            children: [
              // Coin counter - Now clickable
              GestureDetector(
                onTap: () {
                  Navigator.of(context).pushNamed('/quiz/coin-management');
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(
                        0xFF8F7AE8), // Purple color from the screenshot
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    children: [
                      // Gold coin icon
                      Container(
                        width: 24,
                        height: 24,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFFFFD700), // Gold color
                        ),
                        child: const Icon(
                          Icons.star,
                          color: Colors.orangeAccent,
                          size: 18,
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Coin count
                      Text(
                        coins,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // Profile image
              const CircleAvatar(
                radius: 20,
                backgroundImage: AssetImage('assets/images/profile_pic.png'),
                backgroundColor: Colors.white,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
