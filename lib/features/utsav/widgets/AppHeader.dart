import 'package:flutter/material.dart';

class AppHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final bool showDropdown;
  final bool showDivider;
  final List<Widget>? actions;
  final VoidCallback? onBackPressed;
  final VoidCallback? onTitleTap;

  const AppHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.showDropdown = false,
    this.showDivider = true,
    this.actions,
    this.onBackPressed,
    this.onTitleTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top,
        bottom: 8,
        left: 16,
        right: 16,
      ),
      color: Colors.white,
      child: Column(
        children: [
          const SizedBox(height: 16),
          Row(
            children: [
              // Back Button
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: const Color(0xFFBB9F9F)),
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.all(8),
                child: GestureDetector(
                  onTap: onBackPressed ?? () => Navigator.of(context).pop(),
                  child: const Icon(
                    Icons.arrow_back_ios_new,
                    color: Color(0xFFBB9F9F),
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // Title and Subtitle Section
              Expanded(
                child: GestureDetector(
                  onTap: onTitleTap,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            title,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          if (showDropdown)
                            const Icon(
                              Icons.arrow_drop_down,
                              color: Colors.black,
                            ),
                        ],
                      ),
                      if (subtitle != null)
                        Text(
                          subtitle!,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF909090),
                          ),
                        ),
                    ],
                  ),
                ),
              ),

              // Action Buttons
              if (actions != null) ...actions!,
              if (actions == null) ...[
                const Icon(
                  Icons.search,
                  color: Color(0xFF909090),
                  size: 28,
                ),
                const SizedBox(width: 16),
                const Icon(
                  Icons.share,
                  color: Color(0xFF909090),
                  size: 28,
                ),
              ],
            ],
          ),
          if (showDivider)
            const Divider(
              color: Color(0xFF909090),
            ),
        ],
      ),
    );
  }
}
