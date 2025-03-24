import 'package:flutter/material.dart';

class AppHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final bool showDropdown;
  final bool showDivider;
  final List<Widget>? actions;
  final VoidCallback? onBackPressed;
  final VoidCallback? onTitleTap;
  final VoidCallback? onWriteReview;
  final VoidCallback? onReportBusiness;
  final bool showMenu;

  const AppHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.showDropdown = false,
    this.showDivider = true,
    this.actions,
    this.onBackPressed,
    this.onTitleTap,
    this.onWriteReview,
    this.onReportBusiness,
    this.showMenu = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top,
        bottom: 8,
      ),
      color: Colors.white,
      child: Column(
        children: [
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                // Back Button
                SizedBox(
                  height: 36,
                  width: 36,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: const Color(0xFFBB9F9F)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      icon: const Icon(
                        Icons.arrow_back_ios_new,
                        color: Color(0xFFBB9F9F),
                        size: 18,
                      ),
                      onPressed:
                          onBackPressed ?? () => Navigator.of(context).pop(),
                    ),
                  ),
                ),
                const SizedBox(width: 12),

                // Title and Subtitle Section
                if (!showMenu)
                  Expanded(
                    child: GestureDetector(
                      onTap: onTitleTap,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  title,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                  overflow: TextOverflow.ellipsis,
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
                              overflow: TextOverflow.ellipsis,
                            ),
                        ],
                      ),
                    ),
                  ),

                // Action Buttons
                const Spacer(),
                if (actions != null) ...actions!,
                if (actions == null)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 24,
                          minHeight: 24,
                        ),
                        icon: const Icon(
                          Icons.search,
                          color: Color(0xFF909090),
                          size: 24,
                        ),
                        onPressed: () {},
                      ),
                      const SizedBox(width: 16),
                      IconButton(
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 24,
                          minHeight: 24,
                        ),
                        icon: const Icon(
                          Icons.share,
                          color: Color(0xFF909090),
                          size: 24,
                        ),
                        onPressed: () {},
                      ),
                      const SizedBox(width: 16),
                      if (showMenu)
                        PopupMenuButton<String>(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 24,
                            minHeight: 24,
                          ),
                          icon: const Icon(
                            Icons.more_vert,
                            color: Color(0xFF909090),
                            size: 24,
                          ),
                          offset: const Offset(0, 40),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          itemBuilder: (BuildContext context) => [
                            PopupMenuItem<String>(
                              value: 'write_review',
                              onTap: onWriteReview,
                              child: const Text(
                                'Write a review',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                            PopupMenuItem<String>(
                              value: 'report',
                              onTap: onReportBusiness,
                              child: const Text(
                                'Report this Business',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
              ],
            ),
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
