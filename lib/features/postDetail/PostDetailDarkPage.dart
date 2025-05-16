import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:myapp/features/comments/comments.dart';
import 'package:myapp/features/mainPage/widgets/MultiImagePostWidget.dart';
import 'package:myapp/features/mainPage/widgets/PostCardWidget.dart';
import 'package:myapp/features/mainPage/widgets/ReactionDisplayWidget.dart';
import 'package:myapp/features/mainPage/widgets/VideoPostWidget.dart';

import 'widgets/SimpleReadMoreWidget.dart';

// Uncomment if not using the enum from PostCardWidget
// enum ReactionType {
//   like,
//   love,
//   haha,
//   wow,
//   sad,
//   angry,
//   heart,
// }

class PostDetailDarkPage extends StatefulWidget {
  final String username;
  final String followers;
  final String postImage;
  final String profileImage;
  final String description;
  final String location;
  final VoidCallback onBack;
  final PostMediaType mediaType;
  final List<String>? additionalImages;
  final String? videoPath;
  final bool isFollowing;
  final Function(bool)? onFollowChanged;

  const PostDetailDarkPage({
    super.key,
    required this.username,
    required this.followers,
    required this.postImage,
    required this.profileImage,
    required this.description,
    required this.location,
    required this.onBack,
    this.mediaType = PostMediaType.image,
    this.additionalImages,
    this.videoPath,
    this.isFollowing = false,
    this.onFollowChanged,
  });

  @override
  State<PostDetailDarkPage> createState() => _PostDetailDarkPageState();
}

class _PostDetailDarkPageState extends State<PostDetailDarkPage>
    with SingleTickerProviderStateMixin {
  final TextEditingController _commentController = TextEditingController();
  final CommentsService _commentsService = CommentsService();
  bool _isLiked = false;
  int _likeCount = 23; // Default like count
  int _commentCount = 0;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  bool _showBigHeart = false;
  bool _isFollowing = false;
  bool _isBookmarked = false; // Track bookmark state
  ReactionType? _selectedReaction; // Track selected reaction
  bool _showReactionBar = false; // Control visibility of reaction selector
  final GlobalKey _likeButtonKey =
      GlobalKey(); // Reference for positioning reaction bar

  @override
  void initState() {
    super.initState();
    _loadCommentCount();
    _isFollowing = widget.isFollowing;

    // Initialize animation controller for like heart animation
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    // Create scale animation
    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.elasticOut,
      ),
    );

    // Add status listener to reset big heart animation
    _animationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Future.delayed(const Duration(milliseconds: 500), () {
          if (mounted) {
            setState(() {
              _showBigHeart = false;
            });
          }
        });
      }
    });

    // Listen for comment changes
    _commentsService.addListener(_updateCommentCount);

    // Set system UI overlay style for light theme
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ));
  }

  void _loadCommentCount() {
    final String postId = widget.postImage.hashCode.toString();
    _commentCount = _commentsService.getCommentCount(postId);
  }

  @override
  void dispose() {
    _commentController.dispose();
    _animationController.dispose();
    _commentsService.removeListener(_updateCommentCount);

    // Restore system UI overlay style when leaving
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ));
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: SystemUiOverlay.values,
    );

    super.dispose();
  }

  void _updateCommentCount() {
    final String postId = widget.postImage.hashCode.toString();
    final newCount = _commentsService.getCommentCount(postId);

    if (newCount != _commentCount) {
      setState(() {
        _commentCount = newCount;
      });
    }
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;

      if (_isLiked) {
        _selectedReaction = ReactionType.heart;
        _likeCount += 1;
      } else {
        _selectedReaction = null;
        _likeCount = _likeCount > 0 ? _likeCount - 1 : 0;
      }
    });
  }

  void _doubleTapLike() {
    // Only animate if not already liked
    if (!_isLiked) {
      setState(() {
        _isLiked = true;
        _selectedReaction = ReactionType.heart;
        _likeCount += 1;
        _showBigHeart = true;
      });

      // Play animation
      _animationController.reset();
      _animationController.forward();
    }
  }

  void _toggleFollow() {
    final newFollowState = !_isFollowing;
    setState(() {
      _isFollowing = newFollowState;
    });

    // Notify parent widget about follow state change
    if (widget.onFollowChanged != null) {
      widget.onFollowChanged!(newFollowState);
    }
  }

  void _toggleBookmark() {
    setState(() {
      _isBookmarked = !_isBookmarked;
    });
  }

  void _showComments(BuildContext context, String postId) {
    CommentsBottomSheet.show(context, postId);
  }

  @override
  Widget build(BuildContext context) {
    final double statusBarHeight = MediaQuery.of(context).padding.top;
    // Remove unused variables
    const Color primaryRed = Color(0xFFEE3342); // Used in SimpleReadMoreWidget

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top bar with back button and username - Updated to match PostDetailPageWithZoom
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.white.withOpacity(0.97),
                      Colors.white.withOpacity(0.9),
                      Colors.white.withOpacity(0.0),
                    ],
                    stops: const [0.0, 0.6, 1.0],
                  ),
                ),
                padding: EdgeInsets.fromLTRB(16, statusBarHeight + 8, 16, 20),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Back button
                    GestureDetector(
                      onTap: widget.onBack,
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_new,
                          color: Colors.black,
                          size: 16,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),

                    // Username and followers
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            widget.username,
                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              fontFamily: 'FacebookSans',
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            '${widget.followers} Followers',
                            style: TextStyle(
                              color: Colors.grey.shade700,
                              fontSize: 14,
                              fontFamily: 'FacebookSans',
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),

                    // More options - 3 dots vertically aligned
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Follow button
                        OutlinedButton(
                          onPressed: _toggleFollow,
                          style: OutlinedButton.styleFrom(
                            foregroundColor:
                                _isFollowing ? Colors.white : Color(0xFF4976C2),
                            backgroundColor: _isFollowing
                                ? Color(0xFF4976C2)
                                : Colors.transparent,
                            side: const BorderSide(color: Color(0xFF4976C2)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(7),
                            ),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 0),
                            minimumSize: const Size(80, 30),
                          ),
                          child: Text(
                            _isFollowing ? 'Following' : 'Follow',
                            style: TextStyle(
                              fontFamily: 'FacebookSans',
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              color: _isFollowing ? Colors.white : Color(0xFF4976C2),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),

                        // More options icon
                        const Icon(
                          Icons.more_vert,
                          size: 24,
                          color: Colors.black,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // Media content - Not expanded, just fixed height
              SizedBox(
                width: double.infinity,
                height: 300, // Fixed height to match PostCardWidget
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Main image content
                    _buildMediaContent(),

                    // Animated heart overlay on double tap
                    if (_showBigHeart)
                      AnimatedBuilder(
                        animation: _scaleAnimation,
                        builder: (context, child) {
                          return Transform.scale(
                            scale: _scaleAnimation.value,
                            child: Icon(
                              Icons.favorite,
                              color: Colors.red.withOpacity(0.8),
                              size: 120,
                            ),
                          );
                        },
                      ),
                  ],
                ),
              ),

              // Action bar
              _buildActionBar(context),

              // Details directly below the post (Light theme)
              Container(
                width: double.infinity,
                color: Colors.white,
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Brand section
                    Row(
                      children: [
                        // Brand logo
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(4),
                            child: Image.asset(
                              widget.profileImage,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),

                        // Brand name and location
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Brand Name",
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                fontFamily: 'FacebookSans',
                              ),
                            ),
                            Text(
                              "Location",
                              style: TextStyle(
                                color: Colors.black.withOpacity(0.7),
                                fontSize: 14,
                                fontFamily: 'FacebookSans',
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Description with Read more button
                    SimpleReadMoreWidget(
                      text: widget.description,
                      trimLines: 2,
                      style: TextStyle(
                        color: Colors.black.withOpacity(0.9),
                        fontSize: 16,
                        fontFamily: 'FacebookSans',
                        height: 1.4,
                      ),
                      trimCollapsedButtonStyle: const TextStyle(
                        color: Color(
                            0xFFEE3342), // Red "more" text to match header
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        fontFamily: 'FacebookSans',
                      ),
                    ),
                  ],
                ),
              ),

              // Remaining space to push everything up
              Expanded(child: Container()),
            ],
          ),

          // Reaction selector overlay
          if (_showReactionBar) _buildReactionSelector(),
        ],
      ),
    );
  }

  Widget _buildMediaContent() {
    switch (widget.mediaType) {
      case PostMediaType.image:
        return GestureDetector(
          onDoubleTap: _doubleTapLike,
          child: Container(
            width: double.infinity,
            height: MediaQuery.of(context)
                .size
                .width, // Use screen width for a square aspect ratio
            color: Colors.white,
            child: Hero(
              tag: 'image-${widget.postImage}',
              child: Center(
                child: Image.asset(
                  widget.postImage,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: 300, // Fixed height to match PostCardWidget
                  alignment: Alignment.center,
                  frameBuilder:
                      (context, child, frame, wasSynchronouslyLoaded) {
                    // This creates a smoother transition by matching the initial layout
                    if (frame == null) {
                      return Container(
                        width: double.infinity,
                        height: double.infinity,
                        color: Colors.white,
                      );
                    }
                    return child;
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: double.infinity,
                      height: 300, // Fixed height to match PostCardWidget
                      color: Colors.grey.shade200,
                      child: const Center(
                        child: Icon(
                          Icons.image_not_supported,
                          color: Colors.grey,
                          size: 64,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        );

      case PostMediaType.video:
        return VideoPostWidget(
          videoPath: widget.videoPath ??
              'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
          thumbnailPath: widget.postImage,
          onDoubleTap: _doubleTapLike,
          onTap: () {},
        );

      case PostMediaType.multiImage:
        final allImages = [widget.postImage, ...?widget.additionalImages];
        return MultiImagePostWidget(
          imagePaths: allImages,
          height: 300, // Fixed height to match PostCardWidget
          onTap: (_) {},
        );
    }
  }

  // Add action bar method to the PostDetailDarkPage class
  Widget _buildActionBar(BuildContext context) {
    final String postId = widget.postImage.hashCode.toString();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          // Like button with reactions support
          GestureDetector(
            key: _likeButtonKey,
            onTap: _toggleLike,
            onLongPress: () {
              setState(() {
                _showReactionBar = true;
              });
            },
            child: Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.elasticOut,
                  child: _buildReactionIcon(),
                ),
                const SizedBox(width: 4),
                Text(
                  _likeCount.toString(),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    fontFamily: 'FacebookSans',
                    color: _selectedReaction != null
                        ? _getReactionColor(_selectedReaction!)
                        : Colors.black,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),

          // Comment button
          GestureDetector(
            onTap: () => _showComments(context, postId),
            child: Row(
              children: [
                Image.asset(
                  'assets/images/comment.png',
                  width: 28,
                  height: 28,
                ),
                const SizedBox(width: 4),
                Text(
                  _commentCount.toString(),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    fontFamily: 'FacebookSans',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),

          // Share button
          Image.asset(
            "assets/images/share.png",
            width: 24,
            height: 24,
          ),

          const Spacer(),

          // Media type indicator
          if (widget.mediaType == PostMediaType.video)
            const Padding(
              padding: EdgeInsets.only(right: 12.0),
              child: Icon(Icons.videocam, color: Colors.grey, size: 20),
            )
          else if (widget.mediaType == PostMediaType.multiImage)
            const Padding(
              padding: EdgeInsets.only(right: 12.0),
              child: Icon(Icons.photo_library, color: Colors.grey, size: 20),
            ),

          // Bookmark button
          GestureDetector(
            onTap: _toggleBookmark,
            child: Icon(
              _isBookmarked ? Icons.bookmark : Icons.bookmark_border,
              color: Colors.black,
              size: 24,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReactionIcon() {
    if (_selectedReaction == null) {
      return Icon(
        _isLiked ? Icons.favorite : Icons.favorite_border,
        color: _isLiked ? Colors.red : Colors.black,
        size: 32,
      );
    }

    // Return the selected reaction
    switch (_selectedReaction) {
      case ReactionType.like:
        return const Icon(Icons.thumb_up, color: Colors.blue, size: 28);
      case ReactionType.love:
        return const Text('❤️', style: TextStyle(fontSize: 24));
      case ReactionType.haha:
        return const Text('😂', style: TextStyle(fontSize: 24));
      case ReactionType.wow:
        return const Text('😮', style: TextStyle(fontSize: 24));
      case ReactionType.sad:
        return const Text('😢', style: TextStyle(fontSize: 24));
      case ReactionType.angry:
        return const Text('😡', style: TextStyle(fontSize: 24));
      default:
        return Icon(
          _isLiked ? Icons.favorite : Icons.favorite_border,
          color: _isLiked ? Colors.red : Colors.black,
          size: 32,
        );
    }
  }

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

  String _getReactionText(ReactionType? reaction) {
    if (reaction == null) return 'likes';

    switch (reaction) {
      case ReactionType.like:
        return 'likes';
      case ReactionType.love:
        return 'loves';
      case ReactionType.haha:
        return 'laughs';
      case ReactionType.wow:
        return 'wows';
      case ReactionType.sad:
        return 'sads';
      case ReactionType.angry:
        return 'angers';
      default:
        return 'likes';
    }
  }

  Widget _buildReactionSelector() {
    return Positioned(
      bottom:
          60, // Changed from 200 to 120 to position it closer to the action bar
      left: -40,
      right: 0,
      child: Center(
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0.0, end: 1.0),
          duration: const Duration(milliseconds: 250),
          curve: Curves.elasticOut,
          builder: (context, value, child) {
            return Transform.scale(
              scale: value,
              child: child,
            );
          },
          child: Container(
            height: 52,
            width: 320,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 10,
                  spreadRadius: 2,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildReactionOption(ReactionType.like, '👍', 'Like'),
                  _buildReactionOption(ReactionType.love, '❤️', 'Love'),
                  _buildReactionOption(ReactionType.haha, '😂', 'Haha'),
                  _buildReactionOption(ReactionType.wow, '😮', 'Wow'),
                  _buildReactionOption(ReactionType.sad, '😢', 'Sad'),
                  _buildReactionOption(ReactionType.angry, '😡', 'Angry'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildReactionOption(
      ReactionType reaction, String emoji, String tooltip) {
    final isSelected = _selectedReaction == reaction;

    return Tooltip(
      message: tooltip,
      preferBelow: false,
      verticalOffset: -40,
      child: GestureDetector(
        onTap: () {
          _toggleReaction(reaction);
          setState(() {
            _showReactionBar = false;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          transform: Matrix4.identity()..scale(isSelected ? 1.2 : 1.0),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isSelected
                ? _getReactionColor(reaction).withOpacity(0.2)
                : Colors.transparent,
          ),
          child: Text(
            emoji,
            style: const TextStyle(fontSize: 26),
          ),
        ),
      ),
    );
  }

  void _toggleReaction(ReactionType reaction) {
    setState(() {
      if (_selectedReaction == reaction) {
        // Tapping the same reaction removes it
        _selectedReaction = null;
        _isLiked = false;
        _likeCount = _likeCount > 0 ? _likeCount - 1 : 0;
      } else {
        // Setting a different reaction
        if (_selectedReaction == null) {
          // If no previous reaction, increment count
          _likeCount += 1;
        }
        _selectedReaction = reaction;
        _isLiked = true;
      }
    });
  }
}
