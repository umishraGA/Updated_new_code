import 'package:flutter/material.dart';
import 'package:myapp/features/comments/models/comment_model.dart';
import 'package:myapp/features/comments/services/comments_service.dart';
import 'package:myapp/features/comments/widgets/comment_item_widget.dart';

import 'CommentInputWidget.dart';

class CommentsSection extends StatefulWidget {
  final String postId;

  const CommentsSection({
    super.key,
    required this.postId,
  });

  @override
  State<CommentsSection> createState() => _CommentsSectionState();
}

class _CommentsSectionState extends State<CommentsSection> {
  final CommentsService _commentsService = CommentsService();
  late List<CommentModel> _comments;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _loadComments();
  }

  void _loadComments() {
    setState(() {
      _comments = _commentsService.getCommentsForPost(widget.postId);
    });
  }

  void _addComment(String text) {
    final newComment = CommentModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      username: 'You',
      userImage: 'assets/images/username_comment.png',
      text: text,
      timestamp: DateTime.now(),
    );

    _commentsService.addComment(widget.postId, newComment);

    setState(() {
      _comments = _commentsService.getCommentsForPost(widget.postId);
      _isExpanded = true; // Expand comments section when adding a comment
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      elevation: 0.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          // Header with comments count and expand/collapse button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Comments (${_comments.length})',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    fontFamily: 'Poppins',
                  ),
                ),
                InkWell(
                  onTap: () {
                    setState(() {
                      _isExpanded = !_isExpanded;
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Text(
                      _isExpanded ? 'Hide all comments' : 'View all comments',
                      style: TextStyle(
                        color: Theme.of(context).primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Existing comments list (only visible when expanded)
          if (_isExpanded)
            Container(
              constraints: const BoxConstraints(
                maxHeight: 300,
              ),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
              ),
              child: _comments.isEmpty
                  ? const Center(
                      child: Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Text(
                          'No comments yet. Be the first to comment!',
                          style: TextStyle(
                            color: Colors.grey,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      shrinkWrap: true,
                      itemCount: _comments.length,
                      separatorBuilder: (context, index) =>
                          const Divider(height: 1),
                      itemBuilder: (context, index) {
                        return CommentItemWidget(comment: _comments[index]);
                      },
                    ),
            ),

          // Comment input
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: CommentInputWidget(
              onSendComment: _addComment,
              postId: widget.postId,
            ),
          ),
        ],
      ),
    );
  }
}
