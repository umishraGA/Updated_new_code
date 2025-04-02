import 'package:flutter/material.dart';
import 'package:myapp/features/comments/models/comment_model.dart';
import 'package:myapp/features/comments/widgets/comment_item_widget.dart';

class CommentInputWidget extends StatefulWidget {
  final Function(String) onSendComment;
  final String postId;

  const CommentInputWidget({
    super.key,
    required this.onSendComment,
    required this.postId,
  });

  @override
  State<CommentInputWidget> createState() => _CommentInputWidgetState();
}

class _CommentInputWidgetState extends State<CommentInputWidget> {
  final TextEditingController _commentController = TextEditingController();
  final List<CommentModel> _localComments = [];
  CommentModel? _replyingTo;
  String? _lastReplyParentId;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _addComment() {
    if (_commentController.text.trim().isEmpty) return;

    if (_replyingTo != null) {
      // Adding a reply
      final reply = CommentModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        username: 'You',
        userImage: 'assets/images/username_comment.png',
        text: _commentController.text.trim(),
        timestamp: DateTime.now(),
        parentId: _replyingTo!.id,
        isReply: true,
      );

      // Store parent ID for auto-expanding
      final parentId = _replyingTo!.id;

      setState(() {
        _localComments.add(reply);
        widget.onSendComment(_commentController.text.trim());
        _commentController.clear();
        _replyingTo = null;
        _lastReplyParentId = parentId;
      });
    } else {
      // Adding a new comment
      final newComment = CommentModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        username: 'You',
        userImage: 'assets/images/username_comment.png',
        text: _commentController.text.trim(),
        timestamp: DateTime.now(),
      );

      setState(() {
        _localComments.add(newComment);
        widget.onSendComment(_commentController.text.trim());
        _commentController.clear();
        _lastReplyParentId = null;
      });
    }

    // Hide keyboard after submitting
    FocusScope.of(context).unfocus();
  }

  void _startReply(CommentModel comment) {
    setState(() {
      _replyingTo = comment;
      _commentController.clear();
    });

    // Focus the input field
    FocusScope.of(context).requestFocus(FocusNode());
  }

  void _cancelReply() {
    setState(() {
      _replyingTo = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Comments list - only show local comments
        if (_localComments.isNotEmpty)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(bottom: 8.0),
                  child: Text(
                    'Your Comments:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontFamily: 'FacebookSans',
                    ),
                  ),
                ),
                ListView.separated(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _localComments.length,
                  separatorBuilder: (context, index) =>
                      const Divider(height: 8),
                  itemBuilder: (context, index) {
                    // Display newest comments first
                    final reversedIndex = _localComments.length - 1 - index;
                    final comment = _localComments[reversedIndex];

                    return CommentItemWidget(
                      comment: comment,
                      postId: widget.postId,
                      onReply: () => _startReply(comment),
                      autoExpandReplyId: _lastReplyParentId,
                    );
                  },
                ),
              ],
            ),
          ),

        // Reply indicator
        if (_replyingTo != null)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.05),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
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
                InkWell(
                  onTap: _cancelReply,
                  child: const Padding(
                    padding: EdgeInsets.all(4.0),
                    child: Text(
                      'Cancel',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

        // Input field
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 4,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: TextField(
                    controller: _commentController,
                    decoration: InputDecoration(
                      hintText: _replyingTo != null
                          ? 'Write a reply...'
                          : 'Write your comments.....',
                      hintStyle: TextStyle(
                        color: Colors.grey.shade500,
                        fontSize: 14,
                      ),
                      border: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    textCapitalization: TextCapitalization.sentences,
                    maxLines: 1,
                    onSubmitted: (_) => _addComment(),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF426DB3),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: IconButton(
                  icon: const Icon(
                    Icons.send,
                    color: Colors.white,
                    size: 20,
                  ),
                  onPressed: _addComment,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
