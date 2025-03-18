import 'package:flutter/foundation.dart';

import '../models/comment_model.dart';

class CommentsService extends ChangeNotifier {
  // Singleton pattern
  static final CommentsService _instance = CommentsService._internal();
  factory CommentsService() => _instance;
  CommentsService._internal();

  // In-memory storage for comments (in a real app, this would be a database)
  final Map<String, List<CommentModel>> _commentsMap = {};

  // Get comments for a post
  List<CommentModel> getCommentsForPost(String postId) {
    if (!_commentsMap.containsKey(postId)) {
      // Initialize with dummy data if no comments exist
      _commentsMap[postId] = [
        CommentModel.dummy(),
        CommentModel.dummy(),
      ];
    }
    return List.unmodifiable(_commentsMap[postId]!);
  }

  // Add a comment to a post
  void addComment(String postId, CommentModel comment) {
    if (!_commentsMap.containsKey(postId)) {
      _commentsMap[postId] = [];
    }
    _commentsMap[postId]!.add(comment);
    notifyListeners();
  }

  // Get comment count for a post
  int getCommentCount(String postId) {
    if (!_commentsMap.containsKey(postId)) {
      return 0;
    }
    return _commentsMap[postId]!.length;
  }

  // Check if a post has new comments since last viewed
  bool hasNewComments(String postId) {
    return _commentsMap.containsKey(postId) && _commentsMap[postId]!.isNotEmpty;
  }
}
