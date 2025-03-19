import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:myapp/features/comments/comments.dart';
import 'package:myapp/features/mainPage/widgets/MultiImagePostWidget.dart';
import 'package:myapp/features/mainPage/widgets/PostCardWidget.dart';
import 'package:myapp/features/mainPage/widgets/VideoPostWidget.dart';

import 'widgets/SimpleReadMoreWidget.dart';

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
        _likeCount += 1;
      } else {
        _likeCount = _likeCount > 0 ? _likeCount - 1 : 0;
      }
    });
  }

  void _doubleTapLike() {
    // Only animate if not already liked
    if (!_isLiked) {
      setState(() {
        _isLiked = true;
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

  Widget _buildMediaContent() {
    switch (widget.mediaType) {
      case PostMediaType.image:
        return GestureDetector(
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

  @override
  Widget build(BuildContext context) {
    final double statusBarHeight = MediaQuery.of(context).padding.top;
    // Remove unused variables
    const Color primaryRed = Color(0xFFEE3342); // Used in SimpleReadMoreWidget

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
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

                // Profile image
                // CircleAvatar(
                //   radius: 25,
                //   backgroundColor: primaryRed,
                //   backgroundImage: AssetImage(widget.profileImage),
                // ),
                // const SizedBox(width: 12),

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
                          fontFamily: 'Poppins',
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        '${widget.followers} Followers',
                        style: TextStyle(
                          color: Colors.grey.shade700,
                          fontSize: 14,
                          fontFamily: 'Poppins',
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
                            _isFollowing ? Colors.white : Colors.black,
                        backgroundColor:
                            _isFollowing ? Colors.black : Colors.transparent,
                        side: const BorderSide(color: Colors.black),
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
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: _isFollowing ? Colors.white : Colors.black,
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
                            fontFamily: 'Poppins',
                          ),
                        ),
                        Text(
                          "Location",
                          style: TextStyle(
                            color: Colors.black.withOpacity(0.7),
                            fontSize: 14,
                            fontFamily: 'Poppins',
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
                    fontFamily: 'Poppins',
                    height: 1.4,
                  ),
                  trimCollapsedButtonStyle: const TextStyle(
                    color: Color(0xFFEE3342), // Red "more" text to match header
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    fontFamily: 'Poppins',
                  ),
                ),
              ],
            ),
          ),

          // Remaining space to push everything up
          Expanded(child: Container()),
        ],
      ),
    );
  }
}
