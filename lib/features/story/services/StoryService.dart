import 'dart:developer' as dev;

import '../models/StoryModel.dart';

class StoryService {
  static List<StoryModel> getStories() {
    dev.log("Creating story list with video stories");

    return [
      StoryModel(
        id: '1',
        username: 'john_doe',
        profileImage: 'assets/images/story_logo1.png',
        mediaUrl: 'assets/images/story_image1.png',
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      StoryModel(
        id: '2',
        username: 'jane_smith',
        profileImage: 'assets/images/story_logo2.png',
        mediaUrl: 'assets/images/story_image2.png',
        createdAt: DateTime.now().subtract(const Duration(hours: 1)),
      ),
      // Using known working video sample URLs
      StoryModel(
        id: '3',
        username: 'mike_wilson',
        profileImage: 'assets/images/story_logo3.png',
        mediaUrl: 'assets/images/story_image3.png',
        videoUrl:
            'https://videocdn.cdnpk.net/videos/f535a1a7-dd40-552f-8aa8-151e0d208a5d/vertical/previews/clear/large.mp4?token=exp=1742291737~hmac=89f126315b14c3590a71c3687934e7136fde435eabf4269257b18da938ce7928',
        mediaType: StoryMediaType.video,
        createdAt: DateTime.now().subtract(const Duration(minutes: 45)),
      ),
      StoryModel(
        id: '4',
        username: 'sarah_parker',
        profileImage: 'assets/images/story_logo1.png',
        mediaUrl: 'assets/images/story_image1.png',
        videoUrl:
            'https://videocdn.cdnpk.net/videos/533aebb4-5099-5141-87d2-dfb42d57e4b3/vertical/previews/clear/large.mp4?token=exp=1742291762~hmac=b4201e02f1ef885077bbd3ca7567ad360b0181723b7a6d13187a24ae9d03df13',
        mediaType: StoryMediaType.video,
        createdAt: DateTime.now().subtract(const Duration(minutes: 15)),
      ),
      // StoryModel(
      //   id: '5',
      //   username: 'david_brown',
      //   profileImage: 'assets/images/story_logo2.png',
      //   mediaUrl: 'assets/images/story_image2.png',
      //   videoUrl:
      //       'http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4',
      //   mediaType: StoryMediaType.video,
      //   createdAt: DateTime.now().subtract(const Duration(minutes: 5)),
      // ),
    ];
  }
}
