import 'package:flutter/material.dart';

import '../screens/festival_screen.dart';
import '../screens/hinduism_screen.dart';
import '../screens/spiritual_screen.dart';
import '../screens/temple_detail_screen.dart';
import '../screens/temples_screen.dart';

class SpiritualRoutes {
  static const String main = '/spiritual';
  static const String hinduism = '/spiritual/hinduism';
  static const String temples = '/spiritual/temples';
  static const String templeDetail = '/spiritual/temple/detail';
  static const String festivals = '/spiritual/festivals';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case main:
        return MaterialPageRoute(builder: (_) => const SpiritualScreen());
      case hinduism:
        if (settings.arguments is Map<String, dynamic>) {
          final args = settings.arguments as Map<String, dynamic>;
          final bannerImage = args['bannerImage'] as String?;
          return MaterialPageRoute(
              builder: (_) => HinduismScreen(bannerImage: bannerImage));
        }
        return MaterialPageRoute(builder: (_) => const HinduismScreen());
      case temples:
        return MaterialPageRoute(builder: (_) => const TemplesScreen());
      case festivals:
        return MaterialPageRoute(builder: (_) => const FestivalScreen());
      case templeDetail:
        if (settings.arguments is Map<String, dynamic>) {
          final args = settings.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            builder: (_) => TempleDetailScreen(
              templeName: args['templeName'] as String,
              location: args['location'] as String,
              imagePath: args['imagePath'] as String,
              description: args['description'] as String,
              followers: args['followers'] as int,
            ),
          );
        }
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('Invalid arguments for route ${settings.name}'),
            ),
          ),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}
