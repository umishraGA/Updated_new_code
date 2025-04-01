import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:myapp/features/events/screens/events_screen.dart';
import 'package:myapp/features/listings/views/ListingsPage.dart';
import 'package:myapp/features/mainPage/widgets/LocationSearchWidget.dart';
import 'package:myapp/features/mainPage/widgets/SocialFeedWidget.dart';
import 'package:myapp/features/settings/SettingsPage.dart';
import 'package:myapp/features/spiritual/presentation/screens/spiritual_screen.dart';
import 'package:myapp/features/utsav/views/UtsavPage.dart';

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

    // Set full screen mode for edge-to-edge experience
    _setFullScreen();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _hideBottomBarAnimController.dispose();
    // Restore system UI when disposing
    _restoreSystemUI();
    super.dispose();
  }

  // Set full screen mode by hiding system UI
  void _setFullScreen() {
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.immersiveSticky,
      overlays: [], // Hide both status bar and navigation bar
    );
  }

  // Restore system UI when leaving the screen
  void _restoreSystemUI() {
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.immersive,
      overlays: SystemUiOverlay.values, // Show all system overlays
    );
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

  void _hideBottomBar() {
    setState(() {
      _isBottomBarVisible = false;
      _hideBottomBarAnimController.forward();
    });
  }

  void _showBottomBar() {
    setState(() {
      _isBottomBarVisible = true;
      _hideBottomBarAnimController.reverse();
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
                // Scrollable content
                Expanded(
                  child: SocialFeedWidget(
                    scrollController: _scrollController,
                    onDetailViewVisible: (isVisible) {
                      // Hide the bottom navigation bar when detail view is visible
                      if (isVisible) {
                        _hideBottomBar();
                      } else {
                        _showBottomBar();
                      }
                    },
                  ),
                ),
              ],
            ),
      const SpiritualScreen(),
      const ListingsPage(),
      const UtsavPage(),
      const EventsScreen(),
    ];

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      // Remove the app bar since we're including it in the content
      body: screens[_selectedIndex], // Don't wrap in SafeArea for edge-to-edge
      bottomNavigationBar: _showLocationSearch
          ? null
          : AnimatedBuilder(
              animation: _hideBottomBarAnimController,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(0, _hideBottomBarAnimController.value * 150),
                  child: child,
                );
              },
              child: _buildBottomNavBar(theme),
            ),
      extendBody: true, // Extend content behind the bottom navigation bar
      extendBodyBehindAppBar: true, // Extend content behind the app bar area
      resizeToAvoidBottomInset: true,
    );
  }

  Widget _buildBottomNavBar(ThemeData theme) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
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
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                icon: 'assets/images/happening.png',
                label: 'Happening',
                isSelected: _selectedIndex == 0,
                onTap: () => _onItemTapped(0),
              ),
              _buildNavItem(
                icon: 'assets/images/spirtual.png',
                label: 'Spiritual',
                isSelected: _selectedIndex == 1,
                onTap: () => _onItemTapped(1),
              ),
              _buildNavItem(
                icon: 'assets/images/listings.png',
                label: 'Listings',
                isSelected: _selectedIndex == 2,
                onTap: () => _onItemTapped(2),
              ),
              _buildNavItem(
                icon: 'assets/images/utsav.png',
                label: 'Utsav',
                isSelected: _selectedIndex == 3,
                onTap: () => _onItemTapped(3),
              ),
              _buildNavItem(
                icon: 'assets/images/events.png',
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
    required String icon,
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
            Image.asset(
              icon,
              width: 24,
              height: 24,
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
