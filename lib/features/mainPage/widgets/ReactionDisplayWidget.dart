import 'package:flutter/material.dart';

/// Enum representing different types of reactions
enum ReactionType {
  like,
  love,
  haha,
  wow,
  sad,
  angry,
  heart,
}

/// A widget that displays recent reactions for posts or comments
class ReactionDisplayWidget extends StatefulWidget {
  /// The total count of reactions
  final int reactionCount;

  /// Map of reaction types to lists of usernames who reacted
  final Map<ReactionType, List<String>> recentReactions;

  /// The current user's reaction (if any)
  final ReactionType? currentUserReaction;

  /// Whether to show the detailed list on tap
  final bool showDetailedList;

  /// Callback when the display is tapped
  final VoidCallback? onTap;

  /// Callback when the detailed list should be closed
  final VoidCallback? onClose;

  const ReactionDisplayWidget({
    super.key,
    required this.reactionCount,
    required this.recentReactions,
    this.currentUserReaction,
    this.showDetailedList = false,
    this.onTap,
    this.onClose,
  });

  @override
  State<ReactionDisplayWidget> createState() => _ReactionDisplayWidgetState();
}

class _ReactionDisplayWidgetState extends State<ReactionDisplayWidget> {
  @override
  Widget build(BuildContext context) {
    if (widget.reactionCount == 0) return const SizedBox.shrink();

    return GestureDetector(
      onTap: widget.onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildReactionsBar(),

          // Expandable reactions list
          if (widget.showDetailedList) _buildDetailedReactionsList(),
        ],
      ),
    );
  }

  /// Builds the main reactions bar with icons and summary text
  Widget _buildReactionsBar() {
    List<Widget> reactionWidgets = [];
    int totalDisplayed = 0;
    const maxReactionsToShow = 3;

    // First add the reactions with usernames
    widget.recentReactions.forEach((reaction, usernames) {
      if (usernames.isNotEmpty && totalDisplayed < maxReactionsToShow) {
        reactionWidgets.add(
          Container(
            height: 24,
            width: 24,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 2,
                ),
              ],
            ),
            child: _getReactionEmoji(reaction),
          ),
        );
        totalDisplayed++;
      }
    });

    // Add the user's own reaction if present
    if (widget.currentUserReaction != null) {
      bool alreadyShown = false;
      for (var entry in widget.recentReactions.entries) {
        if (entry.key == widget.currentUserReaction &&
            entry.value.contains('You')) {
          alreadyShown = true;
          break;
        }
      }

      if (!alreadyShown && totalDisplayed < maxReactionsToShow) {
        reactionWidgets.insert(
          0,
          Container(
            height: 24,
            width: 24,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 2,
                ),
              ],
            ),
            child: _getReactionEmoji(widget.currentUserReaction!),
          ),
        );
        totalDisplayed++;
      }
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Stack the reaction emojis with proper overlap
          if (reactionWidgets.isNotEmpty)
            SizedBox(
              width: reactionWidgets.length > 1
                  ? 24 + ((reactionWidgets.length - 1) * 16)
                  : 24,
              height: 24,
              child: Stack(
                children: List.generate(reactionWidgets.length, (index) {
                  return Positioned(
                    left: index * 16.0, // Overlap each icon by 8px
                    child: reactionWidgets[index],
                  );
                }),
              ),
            ),
          const SizedBox(width: 8),
          // Show text summary
          Expanded(
            child: Text(
              _buildReactionSummaryText(),
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[700],
                fontFamily: 'FacebookSans',
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  /// Build detailed reactions list with users grouped by reaction type
  Widget _buildDetailedReactionsList() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            spreadRadius: 0,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'All Reactions',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  fontFamily: 'FacebookSans',
                ),
              ),
              if (widget.onClose != null)
                InkWell(
                  onTap: widget.onClose,
                  borderRadius: BorderRadius.circular(16),
                  child: const Padding(
                    padding: EdgeInsets.all(4.0),
                    child: Icon(Icons.close, size: 16),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),

          // List all reaction types with their counts
          ...widget.recentReactions.entries.map((entry) {
            if (entry.value.isEmpty) return const SizedBox.shrink();

            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Container(
                    height: 24,
                    width: 24,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: _getReactionEmoji(entry.key),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    entry.value.join(', '),
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[800],
                      fontFamily: 'FacebookSans',
                    ),
                  ),
                ],
              ),
            );
          }),

          // Your reaction if present
          if (widget.currentUserReaction != null &&
              !widget.recentReactions.entries.any((e) =>
                  e.key == widget.currentUserReaction &&
                  e.value.contains('You')))
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Container(
                    height: 24,
                    width: 24,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: _getReactionEmoji(widget.currentUserReaction!),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'You',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[800],
                      fontFamily: 'FacebookSans',
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  /// Helper to get emoji for reaction type
  Widget _getReactionEmoji(ReactionType type) {
    switch (type) {
      case ReactionType.like:
        return const Center(child: Text('👍', style: TextStyle(fontSize: 13)));
      case ReactionType.love:
        return const Center(child: Text('❤️', style: TextStyle(fontSize: 13)));
      case ReactionType.haha:
        return const Center(child: Text('😂', style: TextStyle(fontSize: 13)));
      case ReactionType.wow:
        return const Center(child: Text('😮', style: TextStyle(fontSize: 13)));
      case ReactionType.sad:
        return const Center(child: Text('😢', style: TextStyle(fontSize: 13)));
      case ReactionType.angry:
        return const Center(child: Text('😡', style: TextStyle(fontSize: 13)));
      case ReactionType.heart:
        return const Center(
            child: Icon(Icons.favorite, color: Colors.red, size: 14));
      default:
        return const SizedBox.shrink();
    }
  }

  /// Helper to get color for a reaction type
  Color _getReactionColor(ReactionType reaction) {
    switch (reaction) {
      case ReactionType.like:
        return Colors.blue;
      case ReactionType.love:
        return Colors.red;
      case ReactionType.haha:
        return Colors.amber;
      case ReactionType.wow:
        return Colors.amber;
      case ReactionType.sad:
        return Colors.blue;
      case ReactionType.angry:
        return Colors.orange;
      case ReactionType.heart:
        return Colors.red;
      default:
        return Colors.black;
    }
  }

  /// Build text summary of reactions
  String _buildReactionSummaryText() {
    List<String> allUsers = [];
    widget.recentReactions.forEach((reaction, users) {
      for (var user in users) {
        if (!allUsers.contains(user)) {
          allUsers.add(user);
        }
      }
    });

    if (widget.currentUserReaction != null && !allUsers.contains('You')) {
      allUsers.insert(0, 'You');
    }

    if (allUsers.isEmpty) {
      return '${widget.reactionCount} ${widget.reactionCount == 1 ? 'like' : 'likes'}';
    }

    if (allUsers.length == 1) {
      return '${allUsers[0]}${widget.reactionCount > 1 ? ' and ${widget.reactionCount - 1} others' : ''}';
    } else if (allUsers.length == 2) {
      return '${allUsers[0]}, ${allUsers[1]}${widget.reactionCount > 2 ? ' and ${widget.reactionCount - 2} others' : ''}';
    } else {
      return '${allUsers[0]}, ${allUsers[1]} and ${widget.reactionCount - 2} others';
    }
  }
}
