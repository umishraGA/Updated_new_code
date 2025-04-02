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
  CommentModel? _replyingTo;
  final TextEditingController _replyController = TextEditingController();
  final FocusNode _replyFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    _loadComments();
  }

  @override
  void dispose() {
    _replyController.dispose();
    _replyFocus.dispose();
    super.dispose();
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

  void _startReply(CommentModel comment) {
    setState(() {
      _replyingTo = comment;
      _isExpanded = true; // Ensure comments are visible when replying
    });

    // Focus on reply field after state update
    Future.delayed(const Duration(milliseconds: 100), () {
      _replyFocus.requestFocus();
    });
  }

  void _cancelReply() {
    setState(() {
      _replyingTo = null;
      _replyController.clear();
    });
    FocusScope.of(context).unfocus();
  }

  void _submitReply() {
    if (_replyController.text.trim().isEmpty || _replyingTo == null) return;

    final reply = CommentModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      username: 'You',
      userImage: 'assets/images/username_comment.png',
      text: _replyController.text.trim(),
      timestamp: DateTime.now(),
      parentId: _replyingTo!.id,
      isReply: true,
    );

    _commentsService.addReply(widget.postId, _replyingTo!.id, reply);

    setState(() {
      _comments = _commentsService.getCommentsForPost(widget.postId);
      _replyController.clear();
      _replyingTo = null;
    });

    FocusScope.of(context).unfocus();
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
                    fontFamily: 'FacebookSans',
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
                            fontFamily: 'FacebookSans',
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
                        return CommentItemWidget(
                          comment: _comments[index],
                          postId: widget.postId,
                          onReply: () => _startReply(_comments[index]),
                        );
                      },
                    ),
            ),

          // Reply input (only visible when replying to a comment)
          if (_replyingTo != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              color: Colors.grey.shade100,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Replying to ${_replyingTo!.username}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                          color: Colors.blue,
                        ),
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: _cancelReply,
                        child: const Text('Cancel'),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 16,
                        backgroundImage:
                            AssetImage('assets/images/profile_pic.png'),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: TextField(
                            controller: _replyController,
                            focusNode: _replyFocus,
                            decoration: const InputDecoration(
                              hintText: 'Write a reply...',
                              hintStyle: TextStyle(fontSize: 13),
                              border: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              contentPadding:
                                  EdgeInsets.symmetric(vertical: 10),
                            ),
                            textCapitalization: TextCapitalization.sentences,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      InkWell(
                        onTap: _submitReply,
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Theme.of(context).primaryColor,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.send,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

          // Main comment input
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
