import 'package:flutter/material.dart';
import 'package:myapp/features/settings/SettingsPage.dart';

import 'widgets/LocationSearchWidget.dart';
import 'widgets/SocialFeedWidget.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> with TickerProviderStateMixin {
  int _selectedIndex = 0;
  bool _showLocationSearch = false;
  late ScrollController _scrollController;
  late AnimationController _hideBottomBarAnimController;
  bool _isBottomBarVisible = true;
  double _lastScrollPosition = 0;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _hideBottomBarAnimController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    _scrollController.addListener(() {
      // Check scroll direction by comparing current position with last position
      final currentPosition = _scrollController.position.pixels;
      final isScrollingDown = currentPosition > _lastScrollPosition;
      _lastScrollPosition = currentPosition;

      if (isScrollingDown) {
        if (_isBottomBarVisible) {
          _isBottomBarVisible = false;
          _hideBottomBarAnimController.forward();
        }
      } else {
        if (!_isBottomBarVisible) {
          _isBottomBarVisible = true;
          _hideBottomBarAnimController.reverse();
        }
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _hideBottomBarAnimController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      _showLocationSearch = false;
    });
  }

  void _toggleLocationSearch() {
    setState(() {
      _showLocationSearch = !_showLocationSearch;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Main content screens
    final List<Widget> screens = [
      _showLocationSearch
          ? LocationSearchWidget(
              currentLocation: 'Sector 38, Noida',
              onBackPressed: _toggleLocationSearch,
            )
          : Column(
              children: [
                // Custom status bar that will stay fixed
                Container(
                  color: const Color(0xFFEF3340),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('9:41', style: TextStyle(color: Colors.white)),
                      Row(
                        children: [
                          Icon(Icons.signal_cellular_alt,
                              color: Colors.white, size: 16),
                          SizedBox(width: 8),
                          Icon(Icons.wifi, color: Colors.white, size: 16),
                          SizedBox(width: 8),
                          Icon(Icons.battery_full,
                              color: Colors.white, size: 16),
                        ],
                      ),
                    ],
                  ),
                ),
                // Scrollable content
                Expanded(
                  child: SocialFeedWidget(scrollController: _scrollController),
                ),
              ],
            ),
      const Placeholder(color: Colors.orange),
      const Placeholder(color: Colors.green),
      const Placeholder(color: Colors.blue),
      const SettingsPage(),
    ];

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      // Remove the app bar since we're including it in the content
      body: SafeArea(
        child: screens[_selectedIndex],
      ),
      bottomNavigationBar: _showLocationSearch
          ? null
          : AnimatedBuilder(
              animation: _hideBottomBarAnimController,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(0, _hideBottomBarAnimController.value * 100),
                  child: child,
                );
              },
              child: _buildBottomNavBar(theme),
            ),
      extendBody: true,
    );
  }

  Widget _buildBottomNavBar(ThemeData theme) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFEF3340),
        borderRadius: BorderRadius.circular(40),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                icon: Icons.storefront_outlined,
                label: 'Happening',
                isSelected: _selectedIndex == 0,
                onTap: () => _onItemTapped(0),
              ),
              _buildNavItem(
                icon: Icons.auto_awesome,
                label: 'Spiritual',
                isSelected: _selectedIndex == 1,
                onTap: () => _onItemTapped(1),
              ),
              _buildNavItem(
                icon: Icons.home_work_outlined,
                label: 'Listings',
                isSelected: _selectedIndex == 2,
                onTap: () => _onItemTapped(2),
              ),
              _buildNavItem(
                icon: Icons.percent,
                label: 'Utsav',
                isSelected: _selectedIndex == 3,
                onTap: () => _onItemTapped(3),
              ),
              _buildNavItem(
                icon: Icons.event,
                label: 'Events',
                isSelected: _selectedIndex == 4,
                onTap: () => _onItemTapped(4),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: Colors.white,
              size: 20,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
