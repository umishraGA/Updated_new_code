import 'dart:async';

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
    return GestureDetector(
      onTap: () {
        // Dismiss keyboard when tapping on the app bar
        FocusScope.of(context).unfocus();
      },
      child: Container(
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
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: textColor.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Icon(
                      Icons.location_on,
                      color: textColor,
                      size: 24,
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
                          Image.asset(
                            'assets/images/down_arrow.png',
                            width: 13,
                            height: 9,
                            color: textColor,
                          )
                        ],
                      ),
                      Text(
                        'Mattyari,Lucknow - 226028',
                        style: AppTextStyles.regular12.withColor(subTitleColor),
                      ),
                    ],
                  ),
                ),
                // Notification bell
                GestureDetector(
                  onTap: () => _navigateToLocationSearch(context),
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    // decoration: BoxDecoration(
                    //   color: textColor.withOpacity(0.23),
                    //   borderRadius: BorderRadius.circular(4),
                    // ),
                    child: Icon(
                      Icons.notifications_outlined,
                      color: textColor,
                      size: 24,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                // Profile image
                const CircleAvatar(
                  radius: 18,
                  backgroundImage: AssetImage('assets/images/profile_pic.png'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (isVisibleSearchBar)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      )
                    ],
                  ),
                  child: Row(
                    children: [
                      const Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(8),
                            bottomLeft: Radius.circular(8),
                          ),
                          child: SearchFieldWithAnimatedHint(),
                        ),
                      ),
                      Container(
                        width: 50,
                        height: 50,
                        decoration: const BoxDecoration(
                          color: Color(0xFFF5F5F5),
                          borderRadius: BorderRadius.horizontal(
                            right: Radius.circular(8),
                          ),
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.search,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
          ],
        ),
      ),
    );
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

/// A TextField with an animated hint that cycles through different suggestions
class SearchFieldWithAnimatedHint extends StatefulWidget {
  const SearchFieldWithAnimatedHint({super.key});

  @override
  State<SearchFieldWithAnimatedHint> createState() =>
      _SearchFieldWithAnimatedHintState();
}

class _SearchFieldWithAnimatedHintState
    extends State<SearchFieldWithAnimatedHint> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  bool _isTextFieldEmpty = true;
  bool _isTextFieldFocused = false;

  @override
  void initState() {
    super.initState();

    // Listen for text changes
    _controller.addListener(() {
      final isEmpty = _controller.text.isEmpty;
      if (isEmpty != _isTextFieldEmpty) {
        setState(() {
          _isTextFieldEmpty = isEmpty;
        });
      }
    });

    // Listen for focus changes
    _focusNode.addListener(() {
      if (_focusNode.hasFocus != _isTextFieldFocused) {
        setState(() {
          _isTextFieldFocused = _focusNode.hasFocus;
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Unfocus the text field when tapping outside
        if (_focusNode.hasFocus) {
          _focusNode.unfocus();
        }
      },
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          // The actual text field
          TextField(
            controller: _controller,
            focusNode: _focusNode,
            cursorColor: Colors.black,
            decoration: const InputDecoration(
              isDense: true,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 15,
              ),
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              filled: true,
              fillColor: Colors.white,
            ),
          ),

          // Animated hint text overlay
          // Only visible when text field is empty
          if (_isTextFieldEmpty)
            const Positioned(
              left: 16,
              child: AnimatedSearchHint(),
            ),
        ],
      ),
    );
  }
}

/// Widget that animates between different search suggestions
class AnimatedSearchHint extends StatefulWidget {
  const AnimatedSearchHint({super.key});

  @override
  State<AnimatedSearchHint> createState() => _AnimatedSearchHintState();
}

class _AnimatedSearchHintState extends State<AnimatedSearchHint> {
  final List<String> _searchSuggestions = [
    '\'Wedding Planner\'',
    '\'Restaurants\'',
    '\'Hotels\'',
    '\'Doctors\'',
    '\'Clinics\'',
    '\'Temples\'',
    '\'Events\'',
  ];

  int _currentIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Start the timer to change suggestions every 2 seconds
    _timer = Timer.periodic(const Duration(seconds: 2), (timer) {
      setState(() {
        _currentIndex = (_currentIndex + 1) % _searchSuggestions.length;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      transitionBuilder: (Widget child, Animation<double> animation) {
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.0, 0.2), // Only vertical movement (y-axis)
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: animation,
              curve: Curves.easeOut,
            )),
            child: child,
          ),
        );
      },
      child: Text(
        key: ValueKey<int>(_currentIndex),
        'Search for ${_searchSuggestions[_currentIndex]}',
        style: const TextStyle(
          color: Colors.grey,
          fontSize: 16,
        ),
      ),
    );
  }
}
