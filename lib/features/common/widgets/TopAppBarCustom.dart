import 'package:flutter/material.dart';
import 'package:myapp/core/theme/AppTextStyles.dart';
import 'package:myapp/features/location/LocationSearchPage.dart';

class TopAppBarCustom extends StatelessWidget {
  const TopAppBarCustom({
    super.key,
    this.color = const Color(0xFFE13C40),
    this.textColor = Colors.white,
    this.subTitleColor = Colors.white,
    this.isVisibleSearchBar = true,
  });

  final Color color;
  final Color textColor;
  final Color subTitleColor;
  final bool isVisibleSearchBar;
  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
          color: color, // Red background
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(18),
            bottomRight: Radius.circular(18),
          ),
        ),
        padding: EdgeInsets.only(
            left: 18,
            right: 18,
            top: 16 +
                MediaQuery.of(context)
                    .padding
                    .top, // Add status bar height padding
            bottom: isVisibleSearchBar ? 22 : 0),
        child: Column(
          children: [
            Row(
              children: [
                // Location icon and address
                GestureDetector(
                  onTap: () => _navigateToLocationSearch(context),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: textColor.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.location_on,
                      color: textColor,
                      size: 30,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Charbag',
                            style:
                                AppTextStyles.semiBold18.withColor(textColor),
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            Icons.arrow_drop_down,
                            color: textColor,
                            size: 36,
                          ),
                        ],
                      ),
                      Text(
                        'Mattyari,Lucknow - 226028',
                        style: AppTextStyles.regular14.withColor(subTitleColor),
                      ),
                    ],
                  ),
                ),
                // Notification bell
                Icon(
                  Icons.notifications_outlined,
                  color: textColor,
                  size: 30,
                ),
                const SizedBox(width: 16),
                // Profile image
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white,
                      width: 2,
                    ),
                  ),
                  child: const CircleAvatar(
                    radius: 24,
                    backgroundImage:
                        AssetImage('assets/images/profile_pic.png'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (isVisibleSearchBar)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 8),
              height: 56,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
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
                        "Search For 'Wedding Planner'",
                        style: AppTextStyles.regular16
                            .withColor(Colors.grey[600]!),
                        maxLines: 1,
                      ),
                    ),
                  ),
                  // Search icon
                  Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: Icon(
                      Icons.search,
                      color: Colors.grey[400],
                      size: 34,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ));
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
}
