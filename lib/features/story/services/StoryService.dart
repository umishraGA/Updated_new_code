import 'dart:developer' as dev;

import '../models/StoryModel.dart';

class StoryService {
  static List<StoryModel> getStories() {
    dev.log("Creating story list with multiple stories per user");

    // All videos now use the local vertical video asset for proper vertical orientation
    const String verticalVideoAsset = 'assets/video/vertical_video.mp4';

    return [
      // John Doe's stories (single image stories)
      StoryModel(
        id: '1',
        username: 'john_doe',
        profileImage: 'assets/images/story_logo1.png',
        mediaUrl: 'assets/images/story_image1.png',
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),

      // Fashion Daily's stories (multiple individual image stories)
      StoryModel(
        id: '2a',
        username: 'fashion_daily',
        profileImage: 'assets/images/story_logo2.png',
        mediaUrl: 'assets/images/story_image2.png',
        createdAt:
            DateTime.now().subtract(const Duration(hours: 1, minutes: 45)),
      ),
      StoryModel(
        id: '2b',
        username: 'fashion_daily',
        profileImage: 'assets/images/story_logo2.png',
        mediaUrl: 'assets/images/story_image1.png',
        createdAt:
            DateTime.now().subtract(const Duration(hours: 1, minutes: 40)),
      ),
      StoryModel(
        id: '2c',
        username: 'fashion_daily',
        profileImage: 'assets/images/story_logo2.png',
        mediaUrl: 'assets/images/story_image2.png',
        createdAt:
            DateTime.now().subtract(const Duration(hours: 1, minutes: 35)),
      ),
      StoryModel(
        id: '2d',
        username: 'fashion_daily',
        profileImage: 'assets/images/story_logo2.png',
        mediaUrl: 'assets/images/story_image3.png',
        createdAt:
            DateTime.now().subtract(const Duration(hours: 1, minutes: 30)),
      ),

      // Mike Wilson's story (vertical video using local asset)
      StoryModel(
        id: '3',
        username: 'mike_wilson',
        profileImage: 'assets/images/story_logo3.png',
        mediaUrl: 'assets/images/story_image3.png',
        videoUrl: verticalVideoAsset, // Local vertical video
        mediaType: StoryMediaType.video,
        createdAt: DateTime.now().subtract(const Duration(minutes: 45)),
      ),

      // Travel Addict's stories (multiple individual video stories)
      StoryModel(
        id: '4a',
        username: 'travel_addict',
        profileImage: 'assets/images/story_logo1.png',
        mediaUrl: 'assets/images/story_image1.png',
        videoUrl: verticalVideoAsset, // Local vertical video
        mediaType: StoryMediaType.video,
        createdAt: DateTime.now().subtract(const Duration(minutes: 40)),
      ),
      StoryModel(
        id: '4b',
        username: 'travel_addict',
        profileImage: 'assets/images/story_logo1.png',
        mediaUrl: 'assets/images/story_image1.png',
        videoUrl: verticalVideoAsset, // Local vertical video
        mediaType: StoryMediaType.video,
        createdAt: DateTime.now().subtract(const Duration(minutes: 35)),
      ),
      StoryModel(
        id: '4c',
        username: 'travel_addict',
        profileImage: 'assets/images/story_logo1.png',
        mediaUrl: 'assets/images/story_image1.png',
        videoUrl: verticalVideoAsset, // Local vertical video
        mediaType: StoryMediaType.video,
        createdAt: DateTime.now().subtract(const Duration(minutes: 30)),
      ),

      // Tech Reviews stories (alternating image and video)
      StoryModel(
        id: '5a',
        username: 'tech_reviews',
        profileImage: 'assets/images/story_logo2.png',
        mediaUrl: 'assets/images/story_image2.png',
        createdAt: DateTime.now().subtract(const Duration(minutes: 25)),
      ),
      StoryModel(
        id: '5b',
        username: 'tech_reviews',
        profileImage: 'assets/images/story_logo2.png',
        mediaUrl: 'assets/images/story_image2.png',
        videoUrl: verticalVideoAsset, // Local vertical video
        mediaType: StoryMediaType.video,
        createdAt: DateTime.now().subtract(const Duration(minutes: 22)),
      ),
      StoryModel(
        id: '5c',
        username: 'tech_reviews',
        profileImage: 'assets/images/story_logo2.png',
        mediaUrl: 'assets/images/story_image3.png',
        createdAt: DateTime.now().subtract(const Duration(minutes: 20)),
      ),
      StoryModel(
        id: '5d',
        username: 'tech_reviews',
        profileImage: 'assets/images/story_logo2.png',
        mediaUrl: 'assets/images/story_image3.png',
        videoUrl: verticalVideoAsset, // Local vertical video
        mediaType: StoryMediaType.video,
        createdAt: DateTime.now().subtract(const Duration(minutes: 15)),
      ),

      // Fitness Guru's story (video)
      StoryModel(
        id: '6',
        username: 'fitness_guru',
        profileImage: 'assets/images/story_logo3.png',
        mediaUrl: 'assets/images/story_image1.png',
        videoUrl: verticalVideoAsset, // Local vertical video
        mediaType: StoryMediaType.video,
        createdAt: DateTime.now().subtract(const Duration(minutes: 10)),
      ),

      // DIY Crafts stories (before/after pair)
      StoryModel(
        id: '7a',
        username: 'diy_crafts',
        profileImage: 'assets/images/story_logo1.png',
        mediaUrl: 'assets/images/story_image3.png',
        createdAt: DateTime.now().subtract(const Duration(minutes: 7)),
      ),
      StoryModel(
        id: '7b',
        username: 'diy_crafts',
        profileImage: 'assets/images/story_logo1.png',
        mediaUrl: 'assets/images/story_image3.png',
        videoUrl: verticalVideoAsset, // Local vertical video
        mediaType: StoryMediaType.video,
        createdAt: DateTime.now().subtract(const Duration(minutes: 5)),
      ),
    ];
  }
}
