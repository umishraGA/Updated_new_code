import 'package:flutter/material.dart';
import 'package:myapp/features/mainPage/data/open_video_from.dart';
import 'package:video_player/video_player.dart';
import 'package:visibility_detector/visibility_detector.dart';

class VideoPostWidget extends StatefulWidget {
  final String videoPath;
  final String thumbnailPath;
  final Function() onDoubleTap;
  final Function()? onTap;
  final bool autoPlay;
  final OpenVideoFrom openVideoFrom;

  const VideoPostWidget({
    super.key,
    required this.videoPath,
    required this.thumbnailPath,
    required this.onDoubleTap,
    this.onTap,
    this.autoPlay = true,
    this.openVideoFrom = OpenVideoFrom.postDetail,
  });

  @override
  State<VideoPostWidget> createState() => _VideoPostWidgetState();
}

class _VideoPostWidgetState extends State<VideoPostWidget>
    with SingleTickerProviderStateMixin {
  late VideoPlayerController _controller;
  bool _isInitialized = false;
  bool _isPlaying = false;
  bool _isVisible = false;
  bool _hasError = false;
  bool _isVideoTapped = false; // Track if video was tapped for play/pause

  // Animation controller for smooth transitions
  late AnimationController _animationController;
  late Animation<double> _playPauseAnimation;

  @override
  void initState() {
    super.initState();
    _initializeVideo();

    // Setup animations
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _playPauseAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.elasticOut,
      ),
    );
  }

  Future<void> _initializeVideo() async {
    try {
      _controller = VideoPlayerController.networkUrl(
        Uri.parse(widget.videoPath),
        videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true),
      );

      await _controller.initialize();

      // Only auto-play if the video is visible and autoPlay is true
      if (mounted) {
        setState(() {
          _isInitialized = true;
          if (_isVisible && widget.autoPlay) {
            _controller.play();
            _isPlaying = true;
          }
        });

        // Add volume listener to update UI when volume changes
        _controller.addListener(() {
          if (mounted) {
            setState(() {
              // Update UI when video finishes and loops
              if (_controller.value.position >= _controller.value.duration) {
                _controller.seekTo(Duration.zero);
              }
            });
          }
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _hasError = true;
        });
      }
    }
  }

  void _togglePlayPause() {
    if (!_isInitialized) return;

    setState(() {
      _isPlaying = !_isPlaying;
      _isVideoTapped = true;
      if (_isPlaying) {
        _controller.play();
        _animationController.reverse(); // Animate out the play button
      } else {
        _controller.pause();
        _animationController.forward(); // Animate in the play button
      }
    });

    // Reset the tap flag after a short delay
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        setState(() {
          _isVideoTapped = false;
        });
      }
    });
  }

  void _handleTap() {
    _togglePlayPause();

    // Only call the parent's onTap if the video was not tapped recently
    Future.delayed(const Duration(milliseconds: 300), () {
      if (!_isVideoTapped && widget.onTap != null) {
        widget.onTap!();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key('video-${widget.videoPath.hashCode}'),
      onVisibilityChanged: (visibilityInfo) {
        final visiblePercentage = visibilityInfo.visibleFraction * 100;
        // Consider video visible if at least 70% is in view
        final isVisible = visiblePercentage > 70;

        if (isVisible != _isVisible) {
          setState(() {
            _isVisible = isVisible;
          });

          // Auto-play when visible and pause when not visible
          if (_isInitialized && widget.autoPlay) {
            if (isVisible) {
              _controller.play();
              _isPlaying = true;
              _animationController.reverse(); // Hide play button
            } else {
              _controller.pause();
              _isPlaying = false;
              _animationController.forward(); // Show play button
            }
          }
        }
      },
      child: GestureDetector(
        onDoubleTap: widget.onDoubleTap,
        onTap: _handleTap,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Video or thumbnail with smooth fade transition
            _isInitialized
                ? AspectRatio(
                    aspectRatio: widget.openVideoFrom == OpenVideoFrom.mainPage
                        ? _controller.value.aspectRatio
                        : 1.4,
                    child: VideoPlayer(_controller),
                  )
                : AnimatedOpacity(
                    opacity: _isInitialized ? 0.0 : 1.0,
                    duration: const Duration(milliseconds: 300),
                    child: Image.asset(
                      widget.thumbnailPath,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: 300,
                    ),
                  ),

            // Loading indicator or error
            if (!_isInitialized && !_hasError)
              TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0.0, end: 1.0),
                duration: const Duration(milliseconds: 500),
                builder: (context, value, child) {
                  return Opacity(
                    opacity: value,
                    child: const CircularProgressIndicator(color: Colors.white),
                  );
                },
              ),

            // Play/Pause button overlay with animation
            AnimatedBuilder(
              animation: _playPauseAnimation,
              builder: (context, child) {
                return _isInitialized && (!_isPlaying || _isVideoTapped)
                    ? Transform.scale(
                        scale: _playPauseAnimation.value,
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.6),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.play_arrow,
                            color: Colors.white,
                            size: 32,
                          ),
                        ),
                      )
                    : const SizedBox.shrink();
              },
            ),

            // Error message with animation
            if (_hasError)
              TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0.0, end: 1.0),
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                builder: (context, value, child) {
                  return Transform.scale(
                    scale: value,
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.error_outline,
                              color: Colors.red, size: 40),
                          const SizedBox(height: 8),
                          const Text(
                            'Unable to load video',
                            style: TextStyle(color: Colors.white),
                          ),
                          TextButton(
                            onPressed: () {
                              setState(() {
                                _hasError = false;
                              });
                              _initializeVideo();
                            },
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),

            // Video controls overlay at bottom with animation
            if (_isInitialized)
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: AnimatedOpacity(
                  opacity: _isVideoTapped ? 1.0 : 0.7,
                  duration: const Duration(milliseconds: 300),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    color: Colors.black.withOpacity(0.6),
                    child: Row(
                      children: [
                        // Mute/Unmute button
                        IconButton(
                          icon: Icon(
                            _controller.value.volume > 0
                                ? Icons.volume_up
                                : Icons.volume_off,
                            color: Colors.white,
                            size: 20,
                          ),
                          onPressed: () {
                            setState(() {
                              if (_controller.value.volume > 0) {
                                _controller.setVolume(0);
                              } else {
                                _controller.setVolume(1.0);
                              }
                            });
                          },
                        ),

                        // Progress indicator
                        Expanded(
                          child: VideoProgressIndicator(
                            _controller,
                            allowScrubbing: true,
                            colors: const VideoProgressColors(
                              playedColor: Colors.white,
                              bufferedColor: Colors.white54,
                              backgroundColor: Colors.white24,
                            ),
                          ),
                        ),

                        // Video duration
                        Padding(
                          padding: const EdgeInsets.only(left: 8),
                          child: Text(
                            '${_formatDuration(_controller.value.position)} / ${_formatDuration(_controller.value.duration)}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // Format duration to MM:SS
  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}
