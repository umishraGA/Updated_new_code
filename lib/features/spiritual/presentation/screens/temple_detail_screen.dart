import 'package:flutter/material.dart';
import 'package:myapp/features/listings/widgets/GalleryGrid.dart';
import 'package:myapp/features/mainPage/widgets/PostCardWidget.dart';
import 'package:myapp/features/postDetail/PostDetailPageWithZoom.dart';
import 'package:myapp/features/spiritual/presentation/screens/following_screen.dart';
import 'package:myapp/features/utsav/widgets/AppHeader.dart';

import '../widgets/AboutUs.dart';
import '../widgets/DarshanPage.dart';
import '../widgets/DonationPage.dart';

class TempleDetailScreen extends StatefulWidget {
  final String templeName;
  final String location;
  final String imagePath;
  final String description;
  final int followers;

  const TempleDetailScreen({
    super.key,
    required this.templeName,
    required this.location,
    required this.imagePath,
    required this.description,
    required this.followers,
  });

  @override
  State<TempleDetailScreen> createState() => _TempleDetailScreenState();
}

class _TempleDetailScreenState extends State<TempleDetailScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  int _selectedTab = 0;

  bool _showingPostDetail = false;
  Map<String, Object> _postDetail = {};
  final Map<String, bool> _followStates = {};
  final bool _isTabBarSticky = false;
  final GlobalKey _tabBarKey = GlobalKey();
  final double _tabBarPosition = 0.0;
  late AnimationController _transitionController;

  // Track whether detail is exiting to handle smooth animation
  bool _isPostDetailExiting = false;

  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
    _tabController.addListener(() {
      setState(() {
        _selectedTab = _tabController.index;
      });
    });
    _transitionController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    _transitionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _fadeAnimation = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _transitionController,
      curve: Curves.easeOutQuart,
      reverseCurve: Curves.easeInQuart,
    ));

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
          child: Stack(children: [
        Column(
          children: [
            const AppHeader(title: ""),
            // Header with image and basic info
            _buildHeader(),

            // Temple stats row
            _buildStatsRow(),

            // Tab bar
            _buildTabBar(),

            // Tab content
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  const AboutUs(),
                  GalleryGrid(
                    images: [
                      widget.imagePath,
                      widget.imagePath,
                      widget.imagePath,
                      widget.imagePath,
                    ],
                  ),
                  DonationPage(imagePath: widget.imagePath),
                  const DarshanPage(),
                  _buildPostsTab(),
                ],
              ),
            ),
          ],
        ),
        if (_showingPostDetail) _buildPostDetailView(),
      ])),
    );
  }

  Widget _buildHeader() {
    return Stack(
      children: [
        // Temple image
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                widget.imagePath,
                fit: BoxFit.cover,
              ),
            )),
      ],
    );
  }

  Widget _buildStatsRow() {
    return Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        child: Column(children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    widget.templeName,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.verified,
                    color: Colors.green,
                    size: 16,
                  ),
                ],
              ),
              Text(
                widget.location,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStatItem('6.63k', 'visits', () {}),
              _buildStatItem('1.10k', 'followers', () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FollowingScreen(),
                  ),
                );
              }),
              _buildStatItem('10.8k', 'Likes', () {}),
            ],
          ),
        ]));
  }

  Widget _buildStatItem(String count, String label, Function()? callback) {
    return GestureDetector(
      onTap: callback,
      child: Row(
        children: [
          Text(
            count,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return TabBar(
      tabAlignment: TabAlignment.start,
      controller: _tabController,
      labelColor: Colors.black,
      unselectedLabelColor: Colors.grey,
      indicatorColor: Colors.red,
      isScrollable: true,
      padding: EdgeInsets.zero,
      labelStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
      unselectedLabelStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      labelPadding: const EdgeInsets.symmetric(horizontal: 16),
      indicatorPadding: EdgeInsets.zero,
      tabs: const [
        Tab(text: 'About us'),
        Tab(text: 'Gallery'),
        Tab(text: 'Donation'),
        Tab(text: 'Darshan'),
        Tab(text: 'Posts'),
      ],
    );
  }

  Widget _buildGalleryTab() {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 1,
      ),
      itemCount: 10,
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            image: DecorationImage(
              image: AssetImage(widget.imagePath),
              fit: BoxFit.cover,
            ),
          ),
        );
      },
    );
  }

  // Post detail view within the stack
  Widget _buildPostDetailView() {
    if (!_showingPostDetail) return const SizedBox.shrink();

    final post = _postDetail;
    final String username = post['username'] as String;

    // Use TweenAnimationBuilder for a more controlled initial animation when opening
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0.95, end: 1.0),
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOutCubic,
      builder: (context, scale, child) {
        // Only apply the scale animation when opening, not when closing
        final effectiveScale = _isPostDetailExiting ? 0.9 : scale;

        return AnimatedOpacity(
          opacity: _isPostDetailExiting ? 0.0 : 1.0,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          child: Transform.scale(
            scale: effectiveScale,
            child: Material(
              color: Colors.white,
              child: SafeArea(
                top: false,
                bottom: false,
                left: false,
                right: false,
                child: PostDetailPageWithZoom(
                  key: const ValueKey('detail-page'),
                  username: username,
                  followers: '15k',
                  postImage: post['postImage'] as String,
                  profileImage: post['profileImage'] as String,
                  description: post['description'] as String,
                  location: 'Location',
                  mediaType: post.containsKey('mediaType')
                      ? post['mediaType'] as PostMediaType
                      : PostMediaType.image,
                  videoPath: post.containsKey('videoPath')
                      ? post['videoPath'] as String
                      : '',
                  additionalImages: post.containsKey('additionalImages')
                      ? (post['additionalImages'] as List<String>)
                      : [],
                  isFollowing: _isFollowing(username),
                  onFollowChanged: (isFollowing) =>
                      _handleFollowChanged(username, isFollowing),
                  onBack: () {
                    // Notify parent widget that detail view is closing
                    // widget.onDetailViewVisible?.call(false);

                    // Start smooth exit animation sequence
                    setState(() {
                      _isPostDetailExiting = true;
                    });

                    // Wait for exit animations to complete before changing view state
                    Future.delayed(const Duration(milliseconds: 200), () {
                      if (mounted) {
                        // Reset post detail visibility
                        setState(() {
                          _showingPostDetail = false;
                          _isPostDetailExiting = false; // Reset flag
                        });

                        // Start the fade animation for the main content
                        _transitionController.reverse();
                      }
                    });
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _handleFollowChanged(String username, bool isFollowing) {
    setState(() {
      _followStates[username] = isFollowing;
    });
  }

  bool _isFollowing(String username) {
    return _followStates[username] ?? false;
  }

  Widget _buildPostsTab() {
    // Sample posts data with explicit typing
    final List<Map<String, Object>> posts = [
      // Another test video post with a different video file
      {
        'profileImage': 'assets/images/story_logo3.png',
        'username': 'User Three',
        'date': '22 Jan 2025 2:20 pm',
        'description': 'New project coming soon! Stay tuned for updates...',
        'postImage': 'assets/images/post_image.png',
        'likes': 203,
        'comments': 54,
      },
      // Multi-image post
      {
        'profileImage': 'assets/images/story_logo1.png',
        'username': 'Photo Gallery',
        'date': '21 Jan 2025 11:30 am',
        'description':
            'Swipe through to see all the amazing photos from our latest adventure! Each image tells a different part of the story. #PhotoGallery #Adventure #Memories',
        'postImage': 'assets/images/post_image.png',
        'mediaType': PostMediaType.multiImage,
        'additionalImages': [
          'assets/images/post_image.png',
          'assets/images/post_image.png',
          'assets/images/post_image.png',
        ],
        'likes': 521,
        'comments': 104,
      },
      {
        'profileImage': 'assets/images/story_logo1.png',
        'username': 'Happening Bazar',
        'date': '21 Jan 2025 11:30 am',
        'description':
            'Special promotion for this weekend only! Don\'t miss out!',
        'postImage': 'assets/images/post_image.png',
        'likes': 45,
        'comments': 12,
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 16),
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        final String postId = post['postImage'].toString().hashCode.toString();
        final String username = post['username'] as String;
        return PostCardWidget(
          key: ValueKey('post-$postId'),
          profileImage: post['profileImage'] as String,
          username: post['username'] as String,
          date: post['date'] as String,
          description: post['description'] as String,
          postImage: post['postImage'] as String,
          likes: post['likes'] as int,
          comments: post['comments'] as int,
          mediaType: PostMediaType.image,
          isFollowing: _isFollowing(username),
          onFollowChanged: (isFollowing) =>
              _handleFollowChanged(username, isFollowing),
          onTap: () {
            // Save post detail
            setState(() {
              _postDetail = {
                ...post,
                'mediaType': post.containsKey('mediaType')
                    ? post['mediaType'] as PostMediaType
                    : PostMediaType.image,
                'videoPath': post.containsKey('videoPath')
                    ? post['videoPath'] as String
                    : '',
                'additionalImages': post.containsKey('additionalImages')
                    ? (post['additionalImages'] as List<String>)
                    : <String>[],
              };
            });

            // Start transition
            _transitionController.forward().then((_) {
              setState(() {
                _showingPostDetail = true;
                _isPostDetailExiting = false;
              });
            });
          },
        );
      },
    );
  }
}
