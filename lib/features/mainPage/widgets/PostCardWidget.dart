import 'package:flutter/material.dart';
import 'package:myapp/features/comments/comments.dart';
import 'package:myapp/features/mainPage/data/open_video_from.dart';
import 'package:myapp/features/mainPage/widgets/MultiImagePostWidget.dart';
import 'package:myapp/features/mainPage/widgets/VideoPostWidget.dart';
import 'package:myapp/features/postDetail/PostDetailPageWithZoom.dart';
import 'package:myapp/features/postDetail/widgets/FullScreenImageViewer.dart';
import 'package:myapp/features/postDetail/widgets/SimpleReadMoreWidget.dart';

enum PostMediaType {
  image,
  video,
  multiImage,
}

enum ReactionType {
  like,
  love,
  haha,
  wow,
  sad,
  angry,
  heart,
}

class PostCardWidget extends StatefulWidget {
  final String profileImage;
  final String username;
  final String date;
  final String description;
  final String postImage;
  final int likes;
  final int comments;
  final Function()? onTap;
  final PostMediaType mediaType;
  final List<String>? additionalImages;
  final String? videoPath;
  final bool isFollowing;
  final Function(bool)? onFollowChanged;

  const PostCardWidget({
    super.key,
    required this.profileImage,
    required this.username,
    required this.date,
    required this.description,
    required this.postImage,
    required this.likes,
    required this.comments,
    this.onTap,
    this.mediaType = PostMediaType.image,
    this.additionalImages,
    this.videoPath,
    this.isFollowing = false,
    this.onFollowChanged,
  });

  @override
  State<PostCardWidget> createState() => _PostCardWidgetState();
}

class _PostCardWidgetState extends State<PostCardWidget>
    with SingleTickerProviderStateMixin {
  bool _isLiked = false;
  bool _isFollowing = false;
  bool _isBookmarked = false;
  int _likeCount = 0;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  bool _showBigHeart = false;
  int _commentCount = 0;
  final CommentsService _commentsService = CommentsService();
  ReactionType? _selectedReaction;
  bool _showReactionBar = false;
  final GlobalKey _likeButtonKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _likeCount = widget.likes;
    _commentCount = widget.comments;
    _isFollowing = widget.isFollowing;

    // Optimized animation controller with same curve as MultiImagePostWidget
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    // Use easeInOut for smoother animations like MultiImagePostWidget
    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );

    // Add status listener to reset big heart animation
    _animationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Future.delayed(const Duration(milliseconds: 300), () {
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
  }

  @override
  void dispose() {
    _animationController.dispose();
    _commentsService.removeListener(_updateCommentCount);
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
        _likeCount += 1;
        _showBigHeart = true;
        _selectedReaction = ReactionType.heart;
      });

      // Reset and play animation with smooth transition
      _animationController.reset();
      _animationController.forward();
    }
  }

  void _showComments(BuildContext context, String postId) {
    CommentsBottomSheet.show(context, postId);
  }

  void _openFullScreenImage(BuildContext context) {
    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        barrierColor: Colors.black,
        pageBuilder: (BuildContext context, _, __) {
          return FullScreenImageViewer(
            imagePath: widget.postImage,
            additionalImages: widget.mediaType == PostMediaType.multiImage
                ? widget.additionalImages
                : null,
            isMultiImage: widget.mediaType == PostMediaType.multiImage,
            onClose: () => Navigator.of(context).pop(),
          );
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(0.0, 0.1);
          const end = Offset.zero;
          const curve = Curves.easeOutCubic;

          var tween =
              Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
          var offsetAnimation = animation.drive(tween);

          return SlideTransition(
            position: offsetAnimation,
            child: FadeTransition(
              opacity: animation,
              child: child,
            ),
          );
        },
      ),
    );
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
    // Show a short feedback message
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isBookmarked
            ? 'Post saved to your bookmarks'
            : 'Post removed from your bookmarks'),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _navigateToPostDetail(BuildContext context) {
    // Pre-cache images for smoother transitions
    precacheImage(AssetImage(widget.postImage), context);

    // For multi-image posts, pre-cache all images
    if (widget.mediaType == PostMediaType.multiImage &&
        widget.additionalImages != null) {
      for (final image in widget.additionalImages!) {
        precacheImage(AssetImage(image), context);
      }
    }

    // Get the position and size of the current post media for container transform
    final RenderBox? renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) {
      // Fallback if we can't get the post dimensions
      _navigateWithFade(context);
      return;
    }

    // Get the position of the post in the global coordinate system
    final Offset position = renderBox.localToGlobal(Offset.zero);

    // Get the size of the post
    final Size size = renderBox.size;

    // Create a Rect representing the post's position and size
    final Rect sourceRect = Rect.fromLTWH(
      position.dx,
      position.dy,
      size.width,
      300, // Fixed height of post image
    );

    // Get the screen size for the destination rect
    final Size screenSize = MediaQuery.of(context).size;

    // The destination rect will be the full screen
    final Rect destinationRect = Rect.fromLTWH(
      0,
      0,
      screenSize.width,
      screenSize.height,
    );

    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            PostDetailPageWithZoom(
          username: widget.username,
          followers: '15k',
          postImage: widget.postImage,
          profileImage: widget.profileImage,
          description: widget.description,
          location: 'Location',
          mediaType: widget.mediaType,
          videoPath: widget.videoPath,
          additionalImages: widget.mediaType == PostMediaType.multiImage
              ? widget.additionalImages
              : null,
          isFollowing: _isFollowing,
          onFollowChanged: widget.onFollowChanged,
          onBack: () => Navigator.pop(context),
        ),
        transitionDuration:
            const Duration(milliseconds: 300), // Shortened from 400ms
        reverseTransitionDuration:
            const Duration(milliseconds: 250), // Shortened from 350ms
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          // Faster animation curve
          var curvedAnimation = CurvedAnimation(
            parent: animation,
            curve: Curves.fastOutSlowIn, // More natural motion curve
            reverseCurve: Curves.fastOutSlowIn,
          );

          // Optimized rect tween with custom curve
          final rectTween = RectTween(
            begin: sourceRect,
            end: destinationRect,
          );

          // Optimized fade animation
          final fadeTween = Tween<double>(
            begin: 0.0,
            end: 1.0,
          ).chain(CurveTween(curve: Curves.easeOut)); // Smoother fade-in

          // For the background color transition
          final colorTween = ColorTween(
            begin: Colors.transparent,
            end: Colors.white,
          );

          return RepaintBoundary(
            // Reduce repainting
            child: Stack(
              children: [
                // Animate the background color
                AnimatedBuilder(
                  animation: animation,
                  builder: (context, child) {
                    return Container(
                      color: colorTween.evaluate(curvedAnimation),
                    );
                  },
                ),

                // Container transform animation
                AnimatedBuilder(
                  animation: curvedAnimation,
                  builder: (context, child) {
                    final rect = rectTween.evaluate(curvedAnimation);
                    if (rect == null) return const SizedBox();

                    return Positioned.fromRect(
                      rect: rect,
                      child: FadeTransition(
                        opacity: fadeTween.animate(animation),
                        child: child,
                      ),
                    );
                  },
                  child: child,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // Fallback navigation with fade animation
  void _navigateWithFade(BuildContext context) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            PostDetailPageWithZoom(
          username: widget.username,
          followers: '15k',
          postImage: widget.postImage,
          profileImage: widget.profileImage,
          description: widget.description,
          location: 'Location',
          mediaType: widget.mediaType,
          videoPath: widget.videoPath,
          additionalImages: widget.mediaType == PostMediaType.multiImage
              ? widget.additionalImages
              : null,
          isFollowing: _isFollowing,
          onFollowChanged: widget.onFollowChanged,
          onBack: () => Navigator.pop(context),
        ),
        transitionDuration: const Duration(milliseconds: 300),
        reverseTransitionDuration: const Duration(milliseconds: 300),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var curve = Curves.easeInOut;
          var curvedAnimation =
              CurvedAnimation(parent: animation, curve: curve);

          return FadeTransition(
            opacity:
                Tween<double>(begin: 0.0, end: 1.0).animate(curvedAnimation),
            child: child,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final String postId = widget.postImage.hashCode.toString();

    return GestureDetector(
      onTap: () {
        // Close reaction selector if it's open
        if (_showReactionBar) {
          setState(() {
            _showReactionBar = false;
          });
          return;
        }

        // Otherwise navigate to post detail
        widget.onTap?.call();
      },
      child: RepaintBoundary(
        // Avoid repainting when parent rebuilds
        child: Container(
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                offset: const Offset(0, 1),
                blurRadius: 10,
              ),
            ],
          ),
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Post header with profile info
                  _buildPostHeader(),

                  // Post description
                  if (widget.description.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      child: SimpleReadMoreWidget(
                        text: widget.description,
                        trimLines: 3,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.4,
                          fontFamily: 'Poppins',
                        ),
                        trimExpandedButtonStyle: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Poppins',
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ),

                  // Post media (image, video, or multi-image)
                  Container(
                    margin: const EdgeInsets.only(top: 8, bottom: 8),
                    width: double.infinity,
                    height: widget.mediaType == PostMediaType.video ? 250 : 300,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(5),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // Media content based on type
                          _buildPostMedia(context),

                          // Animated heart overlay on double tap with improved animation
                          if (_showBigHeart)
                            AnimatedBuilder(
                              animation: _scaleAnimation,
                              builder: (context, child) {
                                return Transform.scale(
                                  scale: _scaleAnimation.value,
                                  child: Container(
                                    width: 150,
                                    height: 150,
                                    decoration: BoxDecoration(
                                      color: Colors.black.withOpacity(0.1),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Center(
                                      child: Icon(
                                        Icons.favorite,
                                        color: Colors.white,
                                        size: 120 * _scaleAnimation.value,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                        ],
                      ),
                    ),
                  ),

                  // Action bar (like, comment, bookmark)
                  _buildActionBar(context, theme),

                  // Divider
                  const Divider(height: 8, thickness: 0.5),
                ],
              ),
              // Reaction selector overlay
              if (_showReactionBar) _buildReactionSelector(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPostHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Profile info section (left side)
          Expanded(
            child: Row(
              children: [
                // Profile image with tap action
                GestureDetector(
                  onTap: widget.onTap,
                  child: CircleAvatar(
                    radius: 24,
                    backgroundColor: const Color(0xFFED3237),
                    child: CircleAvatar(
                      radius: 22,
                      backgroundImage: AssetImage(widget.profileImage),
                    ),
                  ),
                ),
                const SizedBox(width: 13),

                // Username and date (with tap action)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.username,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        fontFamily: 'Poppins',
                      ),
                    ),
                    Text(
                      widget.date,
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 12,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Follow button
          OutlinedButton(
            onPressed: () {
              widget.onFollowChanged?.call(!widget.isFollowing);
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: widget.isFollowing ? Colors.white : Colors.black,
              backgroundColor:
                  widget.isFollowing ? Colors.black : Colors.transparent,
              side: const BorderSide(color: Colors.black),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(7),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
              minimumSize: const Size(80, 30),
            ),
            child: Text(
              widget.isFollowing ? 'Following' : 'Follow',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: widget.isFollowing ? Colors.white : Colors.black,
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
    );
  }

  Widget _buildPostMedia(BuildContext context) {
    switch (widget.mediaType) {
      case PostMediaType.video:
        return SizedBox(
          height: 300,
          width: double.infinity,
          child: Stack(
            children: [
              // Main video
              VideoPostWidget(
                videoPath: widget.videoPath!,
                thumbnailPath: widget.postImage,
                onDoubleTap: _doubleTapLike,
                onTap: widget.onTap,
                autoPlay: true,
                openVideoFrom: OpenVideoFrom.mainPage,
              ),

              // Zoom indicator
              Positioned(
                bottom: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.zoom_out_map,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ),
            ],
          ),
        );
      case PostMediaType.multiImage:
        final allImages = [widget.postImage, ...?widget.additionalImages];
        return MultiImagePostWidget(
          imagePaths: allImages,
          height: 300,
          onTap: (_) => widget.onTap?.call(),
          onDoubleTap: _doubleTapLike,
        );
      case PostMediaType.image:
      default:
        // Using same structure as MultiImagePostWidget for consistency
        return SizedBox(
          height: 300,
          width: double.infinity,
          child: Stack(
            children: [
              // Main image using the same structure as in MultiImagePostWidget
              GestureDetector(
                onTap: widget.onTap,
                onDoubleTap: _doubleTapLike,
                child: Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      // Image with hero animation
                      Hero(
                        tag: 'image-${widget.postImage}',
                        child: Image.asset(
                          widget.postImage,
                          fit: BoxFit.fitWidth,
                          width: double.infinity,
                          height: 300,
                          gaplessPlayback: true,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: double.infinity,
                              height: double.infinity,
                              color: Colors.grey.shade200,
                              child: const Center(
                                child: Icon(
                                  Icons.image_not_supported,
                                  size: 50,
                                  color: Colors.grey,
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      // Zoom indicator - exactly as in MultiImagePostWidget
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.6),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Icon(
                            Icons.zoom_out_map,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
    }
  }

  Widget _buildActionBar(BuildContext context, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          // Like button with reactions support
          GestureDetector(
            onTap: _toggleLike,
            onLongPress: () {
              _showReactionSelector();
            },
            child: Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  child: _buildReactionIcon(),
                ),
                const SizedBox(width: 4),
                Text(
                  _likeCount.toString(),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    fontFamily: 'Poppins',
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
            onTap: () =>
                _showComments(context, widget.postImage.hashCode.toString()),
            child: Row(
              children: [
                Image.asset(
                  'assets/images/comment.png',
                  width: 24,
                  height: 24,
                ),
                const SizedBox(width: 4),
                Text(
                  _commentCount.toString(),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    fontFamily: 'Poppins',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),

          // Share button - using Icon for consistency
          Image.asset(
            'assets/images/share.png',
            width: 22,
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
          color: _isLiked ? Colors.red : Theme.of(context).colorScheme.primary,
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

  Widget _buildReactionSelector() {
    return Positioned(
      bottom: 60, // Position above like button
      left: 0,
      right: 0,
      child: Center(
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0.0, end: 1.0),
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          builder: (context, value, child) {
            return Transform.scale(
              scale: value,
              child: Opacity(
                opacity: value,
                child: child,
              ),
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
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isSelected
                ? _getReactionColor(reaction).withOpacity(0.2)
                : Colors.transparent,
          ),
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 1.0, end: isSelected ? 1.2 : 1.0),
            duration: const Duration(milliseconds: 300),
            curve: Curves.elasticOut,
            builder: (context, value, child) {
              return Transform.scale(
                scale: value,
                child: child,
              );
            },
            child: Text(
              emoji,
              style: const TextStyle(fontSize: 26),
            ),
          ),
        ),
      ),
    );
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

  // Show the reaction selector bar
  void _showReactionSelector() {
    setState(() {
      _showReactionBar = true;
    });
  }
}
