import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';

class CountdownScreen extends StatefulWidget {
  final String categoryName;
  final int level;
  final VoidCallback onCountdownComplete;

  const CountdownScreen({
    super.key,
    required this.categoryName,
    required this.level,
    required this.onCountdownComplete,
  });

  @override
  State<CountdownScreen> createState() => _CountdownScreenState();
}

class _CountdownScreenState extends State<CountdownScreen>
    with SingleTickerProviderStateMixin {
  int _countdown = 3;
  late Timer _timer;
  late AnimationController _animationController;
  late Animation<double> _animation;
  final AudioPlayer _tickSoundPlayer = AudioPlayer();

  @override
  void initState() {
    super.initState();

    // Initialize animation
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _animation = Tween<double>(begin: 1.0, end: 2.5).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOut,
      ),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _animationController.reverse();
        }
      });

    // Initialize audio
    _initAudio();

    // Play tick sound and start countdown
    _playTickSound();

    // Start timer after a short delay
    Future.delayed(const Duration(milliseconds: 300), () {
      _startCountdown();
    });
  }

  Future<void> _initAudio() async {
    try {
      await _tickSoundPlayer
          .setAsset('assets/audio/quiz/countdown-beep-104007.mp3');
    } catch (e) {
      debugPrint('Error initializing countdown audio: $e');
    }
  }

  void _startCountdown() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_countdown > 1) {
        setState(() {
          _countdown--;
        });
        _playTickSound();
        _animationController.forward(from: 0.0);
      } else {
        _timer.cancel();
        // Final tick and completion
        _playTickSound();
        Future.delayed(const Duration(milliseconds: 800), () {
          widget.onCountdownComplete();
        });
      }
    });
  }

  void _playTickSound() {
    // Play a tick sound effect
    HapticFeedback.mediumImpact();
    try {
      _tickSoundPlayer.seek(Duration.zero);
      _tickSoundPlayer.play();
    } catch (e) {
      debugPrint('Error playing countdown sound: $e');
    }
  }

  @override
  void dispose() {
    _timer.cancel();
    _animationController.dispose();
    _tickSoundPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2C94C), // Yellow background
      body: Center(
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Transform.scale(
              scale: _animation.value,
              child: child,
            );
          },
          child: Text(
            '$_countdown',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 120,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
