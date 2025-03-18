import 'package:flutter/material.dart';
import 'package:myapp/features/mainPage/widgets/LocationSearchWidget.dart';

class LocationSearchPage extends StatelessWidget {
  final String currentLocation;

  const LocationSearchPage({
    super.key,
    required this.currentLocation,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LocationSearchWidget(
          currentLocation: currentLocation,
          onBackPressed: () => Navigator.of(context).pop(),
        ),
      ),
    );
  }
}
