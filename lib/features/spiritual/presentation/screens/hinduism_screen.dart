import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:myapp/features/common/widgets/BannerCorousal.dart';
import 'package:myapp/features/spiritual/presentation/screens/aarti_chalisa_screen.dart';
import 'package:myapp/features/spiritual/presentation/screens/articles_screen.dart';
import 'package:myapp/features/spiritual/presentation/screens/live_darshan_screen.dart';
import 'package:myapp/features/spiritual/presentation/screens/panchang_details_screen.dart';
import 'package:myapp/features/spiritual/presentation/screens/temples_screen.dart';

class HinduismScreen extends StatefulWidget {
  const HinduismScreen({super.key});

  @override
  State<HinduismScreen> createState() => _HinduismScreenState();
}

class _HinduismScreenState extends State<HinduismScreen> {
  final AudioPlayer _ramPlayer = AudioPlayer();
  final AudioPlayer _hanumanPlayer = AudioPlayer();
  bool _isPlaying = false;
  final String _selectedTab = 'Ram';

  @override
  void initState() {
    super.initState();
    _initAudio();
  }

  Future<void> _initAudio() async {
    try {
      await _ramPlayer.setAsset('assets/audio/shriram_jairam.mp3');
      await _hanumanPlayer.setAsset('assets/audio/hanumanchalisa.mp3');
    } catch (e) {
      debugPrint('Error initializing audio: $e');
    }
  }

  @override
  void dispose() {
    _ramPlayer.dispose();
    _hanumanPlayer.dispose();
    super.dispose();
  }

  Future<void> _playAudio(String type) async {
    try {
      // Stop any currently playing audio
      if (_isPlaying) {
        await _ramPlayer.stop();
        await _hanumanPlayer.stop();
      }

      // Play the selected audio
      final player = type == 'Ram' ? _ramPlayer : _hanumanPlayer;
      await player.seek(Duration.zero);
      await player.play();
      setState(() {
        _isPlaying = true;
      });
    } catch (e) {
      debugPrint('Error playing audio: $e');
    }
  }

  Future<void> _stopAudio() async {
    try {
      await _ramPlayer.stop();
      await _hanumanPlayer.stop();
      setState(() {
        _isPlaying = false;
      });
    } catch (e) {
      debugPrint('Error stopping audio: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar with background
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: const Color(0xFFFDBB45), // Golden background
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Background image with temple graphics
                  Image.asset(
                    'assets/images/spiritual/hinduism_bg.png',
                    fit: BoxFit.cover,
                  ),
                  // Opacity overlay for better text visibility
                  Container(
                    color: Colors.yellow.withOpacity(0.3),
                  ),
                ],
              ),
            ),
            leading: Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: CircleAvatar(
                backgroundColor: Colors.black.withOpacity(0.2),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black87),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            title: const Text(
              'Hinduism',
              style: TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            actions: const [
              Padding(
                padding: EdgeInsets.only(right: 16.0),
                child: CircleAvatar(
                  backgroundImage: AssetImage('assets/images/profile_pic.png'),
                ),
              ),
            ],
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(60),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      )
                    ],
                  ),
                  child: Row(
                    children: [
                      const Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Search for temple',
                            hintStyle: TextStyle(
                              color: Colors.grey,
                              fontSize: 16,
                            ),
                            isDense: true,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 15,
                            ),
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            filled: true,
                            fillColor: Colors.white,
                          ),
                        ),
                      ),
                      Container(
                        width: 50,
                        height: 50,
                        decoration: const BoxDecoration(
                          color: Color(0xFFF5F5F5),
                          borderRadius: BorderRadius.horizontal(
                            right: Radius.circular(8),
                          ),
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.search,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Audio Player Section
                // const AudioPlayerWidget(),

                // Featured section
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 24, 16, 0),
                  child: Text(
                    'Featured',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 0),
                  child: GridView.count(
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    crossAxisCount: 3,
                    childAspectRatio: 1,
                    crossAxisSpacing: 0,
                    mainAxisSpacing: 0,
                    children: [
                      _buildFeatureGridCard(
                        'Temple',
                        'assets/images/spiritual/temple.png',
                        context,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const TemplesScreen(),
                            ),
                          );
                        },
                      ),
                      _buildFeatureGridCard(
                        'Aarti & Chalisa',
                        'assets/images/spiritual/aarti.png',
                        context,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const AartiChalisaScreen(),
                            ),
                          );
                        },
                      ),
                      _buildFeatureGridCard(
                        'Dharmik Gyan',
                        'assets/images/spiritual/book.png',
                        context,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const PanchangDetailsScreen(),
                            ),
                          );
                        },
                      ),
                      _buildFeatureGridCard(
                        'Articles',
                        'assets/images/spiritual/articles.png',
                        context,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ArticlesScreen(),
                            ),
                          );
                        },
                      ),
                      _buildFeatureGridCard(
                        'Festivals',
                        'assets/images/spiritual/festivals.png',
                        context,
                        onTap: () {},
                      ),
                      _buildFeatureGridCard(
                        'Live Darshan',
                        'assets/images/spiritual/live.png',
                        context,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LiveDarshanScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                // Spiritual Information section
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 10, 16, 16),
                  child: Text(
                    'Spiritual Information',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Image.asset(
                      'assets/images/spiritual/mandala_pattern.png',
                      fit: BoxFit.fitHeight,
                      width: double.infinity,
                    ),
                  ),
                ),

                // Vishu banner
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  child: Container(
                    height: 140,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEF6C00), // Orange background
                      borderRadius: BorderRadius.circular(16),
                      image: const DecorationImage(
                        image: AssetImage(
                            'assets/images/spiritual/vishu_banner.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),

                // Upcoming Pujas section
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 24, 16, 16),
                  child: Text(
                    'Upcoming Pujas',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                const Bannercorousal(
                  imagePaths: [
                    'assets/images/spiritual/ram_navmi.png',
                    'assets/images/spiritual/ram_navmi.png',
                    'assets/images/spiritual/ram_navmi.png',
                  ],
                  height: 160,
                  // viewportFraction: 0.93,
                  margin: EdgeInsets.symmetric(horizontal: 16),
                ),

                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Bless',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.start,
                      ),
                      const Text(
                        'Yourself!',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.start,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Designed with divine blessings in India.',
                        style: TextStyle(
                          color: Colors.grey.withOpacity(0.7),
                          fontSize: 14,
                        ),
                        textAlign: TextAlign.start,
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureGridCard(
      String title, String imagePath, BuildContext context,
      {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 105,
            height: 105,
            decoration: BoxDecoration(
              color: const Color(0xFFFEE7AA), // Light golden background
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              overflow: TextOverflow.ellipsis,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
          ),
        ],
      ),
    );
  }
}

class AudioPlayerWidget extends StatefulWidget {
  const AudioPlayerWidget({super.key});

  @override
  State<AudioPlayerWidget> createState() => _AudioPlayerWidgetState();
}

class _AudioPlayerWidgetState extends State<AudioPlayerWidget> {
  final AudioPlayer _ramPlayer = AudioPlayer();
  final AudioPlayer _hanumanPlayer = AudioPlayer();
  bool _isPlaying = false;
  String _selectedTab = 'Ram';

  @override
  void initState() {
    super.initState();
    _initAudio();
  }

  Future<void> _initAudio() async {
    try {
      await _ramPlayer.setAsset('assets/audio/shriram_jairam.mp3');
      await _hanumanPlayer.setAsset('assets/audio/hanumanchalisa.mp3');
    } catch (e) {
      debugPrint('Error initializing audio: $e');
    }
  }

  @override
  void dispose() {
    _ramPlayer.dispose();
    _hanumanPlayer.dispose();
    super.dispose();
  }

  Future<void> _playAudio(String type) async {
    try {
      // Stop any currently playing audio
      if (_isPlaying) {
        await _ramPlayer.stop();
        await _hanumanPlayer.stop();
      }

      // Play the selected audio
      final player = type == 'Ram' ? _ramPlayer : _hanumanPlayer;
      await player.seek(Duration.zero);
      await player.play();
      setState(() {
        _isPlaying = true;
      });
    } catch (e) {
      debugPrint('Error playing audio: $e');
    }
  }

  Future<void> _stopAudio() async {
    try {
      await _ramPlayer.stop();
      await _hanumanPlayer.stop();
      setState(() {
        _isPlaying = false;
      });
    } catch (e) {
      debugPrint('Error stopping audio: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
      child: Column(
        children: [
          // Tab Selection
          Container(
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
              border: Border.all(color: const Color(0xFFFDBB45)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedTab = 'Ram';
                      });
                      _stopAudio();
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: _selectedTab == 'Ram'
                            ? const Color(0xFFFDBB45)
                            : Colors.white,
                        borderRadius: const BorderRadius.horizontal(
                          left: Radius.circular(25),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          'Ram',
                          style: TextStyle(
                            color: _selectedTab == 'Ram'
                                ? Colors.white
                                : Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedTab = 'Hanuman Chalisa';
                      });
                      _stopAudio();
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: _selectedTab == 'Hanuman Chalisa'
                            ? const Color(0xFFFDBB45)
                            : Colors.white,
                        borderRadius: const BorderRadius.horizontal(
                          right: Radius.circular(25),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          'Hanuman Chalisa',
                          style: TextStyle(
                            color: _selectedTab == 'Hanuman Chalisa'
                                ? Colors.white
                                : Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Player Card
          Container(
            height: 200,
            decoration: BoxDecoration(
              color: _selectedTab == 'Ram'
                  ? const Color(0xFF493240)
                  : const Color(0xFFFF8103),
              borderRadius: BorderRadius.circular(16),
              image: DecorationImage(
                image: AssetImage(
                  _selectedTab == 'Ram'
                      ? 'assets/images/spiritual/ram.png'
                      : 'assets/images/spiritual/hanuman.png',
                ),
                fit: BoxFit.cover,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '0',
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: _selectedTab == 'Ram' ? Colors.white : Colors.black,
                  ),
                ),
                Text(
                  _selectedTab == 'Ram' ? "Today's Chants" : "Today's Chalisa",
                  style: TextStyle(
                    fontSize: 16,
                    color: _selectedTab == 'Ram' ? Colors.white : Colors.black,
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    if (_isPlaying) {
                      _stopAudio();
                    } else {
                      _playAudio(_selectedTab);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: Text(_isPlaying ? 'Stop' : 'Start'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
