import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:visibility_detector/visibility_detector.dart';

class VideoPostWidget extends StatefulWidget {
  final String videoPath;
  final bool autoPlay;
  final bool showControls;
  final VoidCallback? onTap;
  final String? thumbnailImage;

  const VideoPostWidget({
    super.key,
    required this.videoPath,
    this.autoPlay = false,
    this.showControls = true,
    this.onTap,
    this.thumbnailImage,
  });

  @override
  State<VideoPostWidget> createState() => _VideoPostWidgetState();
}

class _VideoPostWidgetState extends State<VideoPostWidget>
    with WidgetsBindingObserver {
  late VideoPlayerController _controller;
  bool _isInitialized = false;
  bool _isPlaying = false;
  bool _showPlayIcon = true;
  double _volume = 1.0;
  bool _isMuted = false;
  bool _isVisible = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initializeVideoPlayer();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      // App goes to background - pause video if playing
      if (_isInitialized && _controller.value.isPlaying) {
        _controller.pause();
      }
    }
  }

  void _initializeVideoPlayer() {
    print('Initializing video player with path: ${widget.videoPath}');

    // Reset state
    setState(() {
      _isInitialized = false;
    });

    try {
      // Check if the video path is a URL or an asset
      if (widget.videoPath.startsWith('http') ||
          widget.videoPath.startsWith('https')) {
        _controller =
            VideoPlayerController.networkUrl(Uri.parse(widget.videoPath));
      } else {
        _controller = VideoPlayerController.asset(widget.videoPath);
      }

      // Add a timeout to initialization to handle cases where it hangs
      Future.delayed(const Duration(seconds: 10), () {
        if (mounted && !_isInitialized) {
          print('Video initialization timed out for: ${widget.videoPath}');
          setState(() {
            // Mark as not initialized if it takes too long
            _isInitialized = false;
          });
        }
      });

      _controller.initialize().then((_) {
        if (!mounted) return;

        // Check if the video has a valid duration
        if (_controller.value.duration == Duration.zero) {
          print('Video has zero duration: ${widget.videoPath}');
          setState(() {
            _isInitialized = false;
          });
          return;
        }

        print(
            'Video initialization complete. Duration: ${_controller.value.duration}');

        setState(() {
          _isInitialized = true;
          _volume = _controller.value.volume;

          // AutoPlay if specified
          if (widget.autoPlay) {
            _controller.play();
            _isPlaying = true;
            _showPlayIcon = false;
            // Hide play icon after a short delay
            Future.delayed(const Duration(milliseconds: 500), () {
              if (mounted) {
                setState(() {
                  _showPlayIcon = false;
                });
              }
            });
          }
        });

        // Add listener for video completion
        _controller.addListener(() {
          if (_controller.value.isPlaying && !_isPlaying) {
            setState(() {
              _isPlaying = true;
            });
          } else if (!_controller.value.isPlaying && _isPlaying) {
            setState(() {
              _isPlaying = false;
            });
          }

          if (_controller.value.position >= _controller.value.duration) {
            setState(() {
              _isPlaying = false;
              _showPlayIcon = true;
            });
          }
        });
      }).catchError((error) {
        print('Error initializing video: $error');
        print('Video path that failed: ${widget.videoPath}');
        if (mounted) {
          setState(() {
            _isInitialized = false;
          });
        }
      });
    } catch (e) {
      print('Exception during video controller creation: $e');
      setState(() {
        _isInitialized = false;
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void _togglePlayPause() {
    if (!_isInitialized) return;

    if (_controller.value.isPlaying) {
      _controller.pause();
      setState(() {
        _isPlaying = false;
        _showPlayIcon = true;
      });
    } else {
      _controller.play();
      setState(() {
        _isPlaying = true;

        // Hide play icon after a short delay when playing
        Future.delayed(const Duration(milliseconds: 500), () {
          if (mounted && _isPlaying) {
            setState(() {
              _showPlayIcon = false;
            });
          }
        });
      });
    }
  }

  void _toggleMute() {
    setState(() {
      if (_isMuted) {
        _controller.setVolume(_volume > 0 ? _volume : 1.0);
        _isMuted = false;
      } else {
        _volume = _controller.value.volume;
        _controller.setVolume(0.0);
        _isMuted = true;
      }
    });
  }

  // Pause video when it goes out of view
  void _handleVisibilityChanged(VisibilityInfo info) {
    final bool isVisible = info.visibleFraction > 0.5;
    _isVisible = isVisible;
    if (_isInitialized) {
      if (!isVisible && _controller.value.isPlaying) {
        _controller.pause();
        // Don't update state here to preserve the "playing" state
      } else if (isVisible && _isPlaying && !_controller.value.isPlaying) {
        // Resume if the video was playing before going out of view
        _controller.play();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_isInitialized) {
      return Container(
        height: 300,
        width: double.infinity,
        color: Colors.black,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Show the thumbnail if available
            if (widget.thumbnailImage != null)
              Image.asset(
                widget.thumbnailImage!,
                width: double.infinity,
                height: 300,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(color: Colors.black);
                },
              ),

            // Loading overlay
            Container(
              color: Colors.black.withOpacity(0.7),
              width: double.infinity,
              height: 300,
            ),

            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CircularProgressIndicator(
                  color: Colors.white,
                ),
                const SizedBox(height: 16),
                widget.videoPath.startsWith('http')
                    ? const Text(
                        'Loading video...',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      )
                    : const Text(
                        'Loading video...',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
              ],
            ),
          ],
        ),
      );
    }

    return VisibilityDetector(
      key: Key('video-${widget.videoPath}'),
      onVisibilityChanged: (info) {
        _handleVisibilityChanged(info);
      },
      child: Container(
        width: double.infinity,
        height: 300,
        color: Colors.black,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Video Player
            GestureDetector(
              onTap: _togglePlayPause,
              child: Hero(
                tag: 'video-${widget.videoPath}',
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    AspectRatio(
                      aspectRatio: _controller.value.aspectRatio,
                      child: VideoPlayer(_controller),
                    ),

                    // Show buffering indicator if video is buffering
                    if (_controller.value.isBuffering)
                      const CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                  ],
                ),
              ),
            ),

            // Play/Pause Overlay Button - Always tappable even if parent has onTap
            if (_showPlayIcon)
              GestureDetector(
                onTap: () {
                  _togglePlayPause();
                  // Skip the parent's onTap when play button is pressed
                  // so it doesn't navigate to detail view
                },
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _isPlaying ? Icons.pause : Icons.play_arrow,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
              ),

            // Detail View Navigation - Separate from play controls
            if (widget.onTap != null)
              Positioned(
                right: 12,
                top: 12,
                child: GestureDetector(
                  onTap: widget.onTap,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(
                      Icons.fullscreen,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ),
              ),

            // Video Controls
            if (widget.showControls)
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(8.0),
                  color: Colors.black.withOpacity(0.5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Play/Pause Button
                      IconButton(
                        icon: Icon(
                          _isPlaying ? Icons.pause : Icons.play_arrow,
                          color: Colors.white,
                        ),
                        onPressed: _togglePlayPause,
                      ),

                      // Video Progress
                      Expanded(
                        child: VideoProgressIndicator(
                          _controller,
                          allowScrubbing: true,
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          colors: const VideoProgressColors(
                            playedColor: Colors.red,
                            bufferedColor: Colors.grey,
                            backgroundColor: Colors.white,
                          ),
                        ),
                      ),

                      // Mute/Unmute Button
                      IconButton(
                        icon: Icon(
                          _isMuted ? Icons.volume_off : Icons.volume_up,
                          color: Colors.white,
                        ),
                        onPressed: _toggleMute,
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
