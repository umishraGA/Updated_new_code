import 'package:flutter/material.dart';
import 'package:myapp/features/mainPage/MainPage.dart';
import 'package:myapp/features/postDetail/PostDetailPage.dart';
import 'package:myapp/features/postDetail/PostDetailPageWithZoom.dart';

class RouteManager {
  static const String mainPage = '/main';
  static const String postDetailPage = '/post_detail';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case mainPage:
        return MaterialPageRoute(
          builder: (_) => const MainPage(),
        );

      case postDetailPage:
        if (settings.arguments is Map<String, dynamic>) {
          final args = settings.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            builder: (_) => PostDetailPageWithZoom(
              username: args['username'] as String,
              followers: args['followers'] as String,
              postImage: args['postImage'] as String,
              profileImage: args['profileImage'] as String,
              description: args['description'] as String,
              location: args['location'] as String,
              onBack: args['onBack'] as VoidCallback,
            ),
          );
        }
        // Fallback if arguments are not provided correctly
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
