import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:myapp/features/comments/comments.dart';
import 'package:myapp/features/mainPage/widgets/MultiImagePostWidget.dart';
import 'package:myapp/features/mainPage/widgets/VideoPostWidget.dart';
import 'package:myapp/features/postDetail/PostDetailDarkPage.dart';
import 'package:myapp/features/postDetail/widgets/FullScreenImageViewer.dart';
import 'package:myapp/features/postDetail/widgets/SimpleReadMoreWidget.dart';

enum PostMediaType {
  image,
  video,
  multiImage,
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
  int _likeCount = 0;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  bool _showBigHeart = false;
  int _commentCount = 0;
  final CommentsService _commentsService = CommentsService();

  @override
  void initState() {
    super.initState();
    _likeCount = widget.likes;
    _commentCount = widget.comments;
    _isFollowing = widget.isFollowing;

    // Initialize animation controller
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

  // Remove the options dialog and directly open full screen
  void _handleImageTap() {
    _openFullScreenImage(context);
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

  void _navigateToPostDetail(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PostDetailDarkPage(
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
      ),
    );
  }

  Widget _buildMediaContent() {
    switch (widget.mediaType) {
      case PostMediaType.image:
        return GestureDetector(
          onDoubleTap: _doubleTapLike,
          onTap: widget.onTap,
          child: Stack(
            alignment: Alignment.bottomRight,
            children: [
              Hero(
                tag: 'image-${widget.postImage}',
                child: Image.asset(
                  widget.postImage,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: 300,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: double.infinity,
                      height: 300,
                      color: Colors.grey.shade200,
                      child: const Center(
                        child: Icon(Icons.image_not_supported,
                            size: 50, color: Colors.grey),
                      ),
                    );
                  },
                ),
              ),

              // Zoom indicator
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
        );

      case PostMediaType.video:
        return VideoPostWidget(
          videoPath: widget.videoPath ??
              'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
          autoPlay: false,
          showControls: false,
          thumbnailImage: widget.postImage,
          onTap: () => widget.onTap?.call(),
        );

      case PostMediaType.multiImage:
        final allImages = [widget.postImage, ...?widget.additionalImages];
        return MultiImagePostWidget(
          imagePaths: allImages,
          onTap: (_) => widget.onTap?.call(),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Generate a unique post ID based on the post image
    final String postId = widget.postImage.hashCode.toString();

    return Container(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Post header with profile info
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Profile info section (left side)
                Expanded(
                  child: Row(
                    children: [
                      // Profile image with tap action
                      InkWell(
                        onTap: () => _navigateToPostDetail(context),
                        child: CircleAvatar(
                          radius: 24,
                          backgroundColor: const Color(0xFFED3237),
                          child: widget.profileImage.endsWith('.svg')
                              ? SvgPicture.asset(
                                  widget.profileImage,
                                  width: 24,
                                  height: 24,
                                  colorFilter: const ColorFilter.mode(
                                    Colors.white,
                                    BlendMode.srcIn,
                                  ),
                                )
                              : CircleAvatar(
                                  radius: 22,
                                  backgroundImage:
                                      AssetImage(widget.profileImage),
                                ),
                        ),
                      ),
                      const SizedBox(width: 13),

                      // Username and date (with tap action)
                      Expanded(
                        child: InkWell(
                          onTap: () => _navigateToPostDetail(context),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    widget.username,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      fontFamily: 'Poppins',
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  // Container(
                                  //   width: 6,
                                  //   height: 6,
                                  //   decoration: const BoxDecoration(
                                  //     color: Colors.grey,
                                  //     shape: BoxShape.circle,
                                  //   ),
                                  // ),
                                  // const SizedBox(width: 8),
                                  // Expanded(
                                  //   child: Text(
                                  //     widget.date,
                                  //     style: const TextStyle(
                                  //       color: Colors.grey,
                                  //       fontSize: 14,
                                  //       fontFamily: 'Poppins',
                                  //     ),
                                  //     overflow: TextOverflow.ellipsis,
                                  //   ),
                                  // ),
                                ],
                              ),
                              Text(
                                widget.date,
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 14,
                                  fontFamily: 'Poppins',
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Follow button
                OutlinedButton(
                  onPressed: _toggleFollow,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: _isFollowing ? Colors.white : Colors.black,
                    backgroundColor:
                        _isFollowing ? Colors.black : Colors.transparent,
                    side: const BorderSide(color: Colors.black),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(7),
                    ),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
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
          ),
          // Post description
          if (widget.description.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: SimpleReadMoreWidget(
                text: widget.description,
                trimLines: 2,
                style: const TextStyle(
                  fontSize: 16,
                  height: 1.4,
                  fontFamily: 'Poppins',
                ),
              ),
            ),
          // Post media
          Container(
            margin: const EdgeInsets.only(top: 8, bottom: 8),
            width: double.infinity,
            height: 300,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Media content based on type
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
                            color: Colors.white.withOpacity(0.8),
                            size: 120,
                          ),
                        );
                      },
                    ),
                ],
              ),
            ),
          ),
          // Post actions (like, comment, share)
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 8),
            child: Row(
              children: [
                // Like button
                GestureDetector(
                  onTap: _toggleLike,
                  child: Row(
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.elasticOut,
                        child: Icon(
                          _isLiked ? Icons.favorite : Icons.favorite_border,
                          color:
                              _isLiked ? Colors.red : theme.colorScheme.primary,
                          size: 32,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        _likeCount.toString(),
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

                // Comment button - updated to use CommentsBottomSheet
                GestureDetector(
                  onTap: () => _showComments(context, postId),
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
                    child:
                        Icon(Icons.photo_library, color: Colors.grey, size: 20),
                  ),

                // Bookmark button
                Image.asset(
                  "assets/images/bookmark.png",
                  width: 24,
                  height: 24,
                ),
              ],
            ),
          ),

          const Divider(height: 8, thickness: 0.5),
        ],
      ),
    );
  }
}
