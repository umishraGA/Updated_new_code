class CommentModel {
  final String id;
  final String username;
  final String userImage;
  final String text;
  final DateTime timestamp;

  CommentModel({
    required this.id,
    required this.username,
    required this.userImage,
    required this.text,
    required this.timestamp,
  });

  // Factory method to create a dummy comment
  factory CommentModel.dummy() {
    return CommentModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      username: 'User',
      userImage: 'assets/images/avatar.png',
      text:
          'Lorem ipsum is a dummy or placeholder text commonly used in graphic design, publishing, and web development.',
      timestamp: DateTime.now(),
    );
  }
}
