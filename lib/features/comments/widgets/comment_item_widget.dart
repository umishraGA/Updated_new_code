import 'package:flutter/material.dart';
import 'package:timeago/timeago.dart' as timeago;

import '../models/comment_model.dart';
import '../services/comments_service.dart';

class CommentItemWidget extends StatefulWidget {
  final CommentModel comment;
  final String postId;
  final VoidCallback? onReply;
  final String? autoExpandReplyId;

  const CommentItemWidget({
    super.key,
    required this.comment,
    required this.postId,
    this.onReply,
    this.autoExpandReplyId,
  });

  @override
  State<CommentItemWidget> createState() => _CommentItemWidgetState();
}

class _CommentItemWidgetState extends State<CommentItemWidget> {
  final CommentsService _commentsService = CommentsService();
  bool _showReplies = false;
  late List<CommentModel> _replies;

  @override
  void initState() {
    super.initState();
    _loadReplies();

    // Auto-expand if this is the parent of a newly added reply
    if (widget.autoExpandReplyId != null &&
        widget.autoExpandReplyId == widget.comment.id) {
      _showReplies = true;
    }
  }

  @override
  void didUpdateWidget(CommentItemWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Refresh replies when widget updates
    _loadReplies();

    // Auto-expand if this is the parent of a newly added reply
    if (widget.autoExpandReplyId != null &&
        widget.autoExpandReplyId == widget.comment.id &&
        widget.autoExpandReplyId != oldWidget.autoExpandReplyId) {
      _showReplies = true;
    }
  }

  void _loadReplies() {
    _replies =
        _commentsService.getRepliesForComment(widget.postId, widget.comment.id);
  }

  void _toggleReplies() {
    setState(() {
      _showReplies = !_showReplies;
    });
  }

  // Used to force expand replies from parent
  void expandReplies() {
    if (!_showReplies && _replies.isNotEmpty) {
      setState(() {
        _showReplies = true;
      });
    }
  }

  // Refresh replies
  void refreshReplies() {
    setState(() {
      _loadReplies();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // User profile image
              Image.asset(
                widget.comment.userImage,
                width: 40,
                height: 40,
              ),
              const SizedBox(width: 12),

              // Comment content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Username
                    Text(
                      widget.comment.username,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        fontFamily: 'FacebookSans',
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.comment.text,
                      style: const TextStyle(
                        fontSize: 14,
                        fontFamily: 'FacebookSans',
                      ),
                    ),
                    const SizedBox(height: 6),
                    // Action row - time and reply button
                    Row(
                      children: [
                        Text(
                          timeago.format(widget.comment.timestamp),
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        const SizedBox(width: 16),
                        if (!widget.comment.isReply && widget.onReply != null)
                          GestureDetector(
                            onTap: widget.onReply,
                            child: Text(
                              'Reply',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).primaryColor,
                              ),
                            ),
                          ),
                      ],
                    ),

                    // Show replies toggle if this comment has replies
                    if (_replies.isNotEmpty && !widget.comment.isReply)
                      Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: GestureDetector(
                          onTap: _toggleReplies,
                          child: Text(
                            _showReplies
                                ? 'Hide ${_replies.length} ${_replies.length == 1 ? 'reply' : 'replies'}'
                                : 'View ${_replies.length} ${_replies.length == 1 ? 'reply' : 'replies'}',
                            style: TextStyle(
                              fontSize: 12,
                              color: Theme.of(context).primaryColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // Replies section
        if (_showReplies && _replies.isNotEmpty)
          Container(
            margin: const EdgeInsets.only(left: 35),
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(
                  color: Colors.grey.shade300,
                  width: 1,
                ),
              ),
            ),
            child: ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _replies.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: CommentItemWidget(
                    comment: _replies[index],
                    postId: widget.postId,
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}
