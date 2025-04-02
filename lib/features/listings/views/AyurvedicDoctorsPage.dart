import 'package:flutter/material.dart';
import 'package:myapp/features/listings/widgets/ClinicCard.dart';
import 'package:myapp/features/utsav/widgets/AppHeader.dart';

class AyurvedicDoctorsPage extends StatefulWidget {
  const AyurvedicDoctorsPage({super.key});

  @override
  State<AyurvedicDoctorsPage> createState() => _AyurvedicDoctorsPageState();
}

class _AyurvedicDoctorsPageState extends State<AyurvedicDoctorsPage> {
  String _selectedSort = 'Most Relevant';
  String _selectedRating = 'Any';

  void _showSortBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Sort By',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              ...[
                'Most Relevant',
                'Rating: High to Low',
                'Rating: Low to High',
                'Distance: Near to Far',
                'Distance: Far to Near',
              ].map((option) => _buildSortOption(option)),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSortOption(String option) {
    final isSelected = _selectedSort == option;
    return InkWell(
      onTap: () {
        setState(() {
          _selectedSort = option;
        });
        Navigator.pop(context);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                border: Border.all(
                  color:
                      isSelected ? const Color(0xFFED3237) : Colors.grey[400]!,
                  width: 2,
                ),
                shape: BoxShape.circle,
                color: isSelected ? const Color(0xFFED3237) : Colors.white,
              ),
              child: isSelected
                  ? const Icon(
                      Icons.check,
                      size: 16,
                      color: Colors.white,
                    )
                  : null,
            ),
            const SizedBox(width: 12),
            Text(
              option,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showRatingsBottomSheet() {
    String tempSelectedRating =
        _selectedRating; // Temporary state for the bottom sheet

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return StatefulBuilder(
          // Use StatefulBuilder to rebuild bottom sheet content
          builder: (context, setModalState) {
            return SafeArea(
              child: Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: SingleChildScrollView(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 24, horizontal: 16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Ratings',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Container(
                              decoration: const BoxDecoration(
                                color: Color(0xFF4A73C3),
                                shape: BoxShape.circle,
                              ),
                              child: IconButton(
                                onPressed: () => Navigator.pop(context),
                                icon: const Icon(Icons.close,
                                    color: Colors.white),
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(
                                  minWidth: 40,
                                  minHeight: 40,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 32),
                        ...[
                          'Any',
                          '3.5+',
                          '4.0+',
                          '4.5+',
                          '5',
                        ].map((option) => InkWell(
                              onTap: () {
                                setModalState(() {
                                  tempSelectedRating = option;
                                });
                              },
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 12),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 24,
                                      height: 24,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: tempSelectedRating == option
                                              ? const Color(0xFFED3237)
                                              : Colors.grey[400]!,
                                          width: 2,
                                        ),
                                        borderRadius: BorderRadius.circular(4),
                                        color: tempSelectedRating == option
                                            ? const Color(0xFFED3237)
                                            : Colors.white,
                                      ),
                                      child: tempSelectedRating == option
                                          ? const Icon(
                                              Icons.check,
                                              size: 16,
                                              color: Colors.white,
                                            )
                                          : null,
                                    ),
                                    const SizedBox(width: 12),
                                    Text(
                                      option,
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )),
                        const SizedBox(height: 32),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              _selectedRating = tempSelectedRating;
                            });
                            Navigator.pop(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFED3237),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            'Apply Filters',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextButton(
                          onPressed: () {
                            setState(() {
                              _selectedRating = 'Any';
                            });
                            Navigator.pop(context);
                          },
                          style: TextButton.styleFrom(
                            foregroundColor: const Color(0xFFED3237),
                          ),
                          child: const Text(
                            'Clear Filters',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Custom App Bar with location
            const AppHeader(
              title: 'Ayurvedic Doctors',
              subtitle: 'Mattyari,Lucknow - 226028',
              showDropdown: true,
            ),

            // Scrollable content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Banner Carousel
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Positioned.fill(
                        child: Image.asset(
                          'assets/images/utsav/banners/limited_time_offer.png',
                          width: double.infinity,
                          // height: double.infinity,
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),

                    // Filter buttons row
                    _buildFilterRow(),

                    // Search results count
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 16, right: 16, bottom: 10),
                      child: Text(
                        '200 Results for your Search',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[800],
                        ),
                      ),
                    ),

                    // Clinic listings
                    const ClinicCard(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterRow() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Row(
        children: [
          _buildFilterButton(
            'All Filters',
            icon: Icons.filter_list,
            isFirst: true,
          ),
          _buildFilterButton(
            'Sort By',
            icon: Icons.sort,
            showDropdown: true,
            onTap: _showSortBottomSheet,
          ),
          _buildFilterButton(
            'Ratings',
            showDropdown: true,
            onTap: _showRatingsBottomSheet,
          ),
          _buildFilterButton(
            'HB Verified',
            showDropdown: true,
          ),
        ],
      ),
    );
  }

  Widget _buildFilterButton(
    String label, {
    IconData? icon,
    bool showDropdown = false,
    bool isFirst = false,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: EdgeInsets.only(right: 8, left: isFirst ? 4 : 0),
      child: ElevatedButton(
        onPressed: onTap ?? () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFF8F9FA),
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: const BorderSide(color: Color(0xFFDADCE0)),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 20,
                color: Colors.black,
              ),
              const SizedBox(width: 8),
            ],
            Text(
              label,
              style: const TextStyle(color: Colors.black),
            ),
            if (showDropdown) ...[
              const SizedBox(width: 4),
              const Icon(
                Icons.arrow_drop_down,
                size: 20,
                color: Colors.black,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
