import 'package:flutter/material.dart';

import '../services/comments_service.dart';
import 'comments_bottom_sheet.dart';

class CommentsButton extends StatelessWidget {
  final String postId;
  final Color? color;

  const CommentsButton({
    super.key,
    required this.postId,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final commentsService = CommentsService();
    final commentCount = commentsService.getCommentCount(postId);

    return GestureDetector(
      onTap: () => CommentsBottomSheet.show(context, postId),
      child: Row(
        children: [
          Image.asset(
            'assets/images/comment.png',
            width: 20,
            height: 20,
            color: color ?? Colors.black,
          ),
          const SizedBox(width: 4),
          Text(
            commentCount.toString(),
            style: TextStyle(
              color: color ?? Colors.black,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
