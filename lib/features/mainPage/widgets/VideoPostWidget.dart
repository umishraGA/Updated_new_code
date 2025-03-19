import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:visibility_detector/visibility_detector.dart';

class VideoPostWidget extends StatefulWidget {
  final String videoPath;
  final String thumbnailPath;
  final Function() onDoubleTap;
  final Function()? onTap;
  final bool autoPlay;

  const VideoPostWidget({
    super.key,
    required this.videoPath,
    required this.thumbnailPath,
    required this.onDoubleTap,
    this.onTap,
    this.autoPlay = true,
  });

  @override
  State<VideoPostWidget> createState() => _VideoPostWidgetState();
}

class _VideoPostWidgetState extends State<VideoPostWidget> {
  late VideoPlayerController _controller;
  bool _isInitialized = false;
  bool _isPlaying = false;
  bool _isVisible = false;
  bool _hasError = false;
  bool _isVideoTapped = false; // Track if video was tapped for play/pause

  @override
  void initState() {
    super.initState();
    _initializeVideo();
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
      } else {
        _controller.pause();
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
            } else {
              _controller.pause();
              _isPlaying = false;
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
            // Video or thumbnail
            _isInitialized
                ? AspectRatio(
                    aspectRatio: _controller.value.aspectRatio,
                    child: VideoPlayer(_controller),
                  )
                : Image.asset(
                    widget.thumbnailPath,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: 300,
                  ),

            // Loading indicator or error
            if (!_isInitialized && !_hasError)
              const CircularProgressIndicator(color: Colors.white),

            // Play/Pause button overlay
            if (_isInitialized && !_isPlaying)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.black.withAlpha(128),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.play_arrow,
                  color: Colors.white,
                  size: 32,
                ),
              ),

            // Error message
            if (_hasError)
              Center(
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

            // Video controls overlay at bottom
            if (_isInitialized)
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  color: Colors.black.withAlpha(77),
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
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
