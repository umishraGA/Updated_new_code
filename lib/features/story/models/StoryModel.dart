enum StoryMediaType {
  image,
  video,
}

class StoryModel {
  final String id;
  final String username;
  final String profileImage;
  final String mediaUrl;
  final String? videoUrl;
  final StoryMediaType mediaType;
  final DateTime createdAt;
  final bool isViewed;

  StoryModel({
    required this.id,
    required this.username,
    required this.profileImage,
    required this.mediaUrl,
    this.videoUrl,
    this.mediaType = StoryMediaType.image,
    required this.createdAt,
    this.isViewed = false,
  }) {
    // Print creation info for debugging
    if (mediaType == StoryMediaType.video) {
      print("Created video story: $id with URL: $videoUrl");
    }
  }

  factory StoryModel.fromJson(Map<String, dynamic> json) {
    return StoryModel(
      id: json['id'] as String,
      username: json['username'] as String,
      profileImage: json['profileImage'] as String,
      mediaUrl: json['mediaUrl'] as String,
      videoUrl: json['videoUrl'] as String?,
      mediaType: json['mediaType'] == 'video'
          ? StoryMediaType.video
          : StoryMediaType.image,
      createdAt: DateTime.parse(json['createdAt'] as String),
      isViewed: json['isViewed'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'profileImage': profileImage,
      'mediaUrl': mediaUrl,
      'videoUrl': videoUrl,
      'mediaType': mediaType == StoryMediaType.video ? 'video' : 'image',
      'createdAt': createdAt.toIso8601String(),
      'isViewed': isViewed,
    };
  }

  @override
  String toString() {
    return 'StoryModel{id: $id, mediaType: $mediaType, videoUrl: $videoUrl}';
  }

  StoryModel copyWith({
    String? id,
    String? username,
    String? profileImage,
    String? mediaUrl,
    String? videoUrl,
    StoryMediaType? mediaType,
    DateTime? createdAt,
    bool? isViewed,
  }) {
    return StoryModel(
      id: id ?? this.id,
      username: username ?? this.username,
      profileImage: profileImage ?? this.profileImage,
      mediaUrl: mediaUrl ?? this.mediaUrl,
      videoUrl: videoUrl ?? this.videoUrl,
      mediaType: mediaType ?? this.mediaType,
      createdAt: createdAt ?? this.createdAt,
      isViewed: isViewed ?? this.isViewed,
    );
  }
}
