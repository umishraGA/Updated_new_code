import 'package:flutter/material.dart';
import 'package:myapp/features/listings/views/EnquiryPage.dart';
import 'package:myapp/features/listings/views/ReportIssuePage.dart';
import 'package:myapp/features/listings/views/WriteReviewPage.dart';
import 'package:myapp/features/listings/widgets/AboutUs.dart';
import 'package:myapp/features/listings/widgets/GalleryGrid.dart';
import 'package:myapp/features/listings/widgets/ProductsList.dart';
import 'package:myapp/features/listings/widgets/RatingItem.dart';
import 'package:myapp/features/listings/widgets/ReviewsList.dart';
import 'package:myapp/features/mainPage/widgets/PostCardWidget.dart';
import 'package:myapp/features/utsav/widgets/AppHeader.dart';

import '../../postDetail/PostDetailPageWithZoom.dart';

class ClinicDetailsPage extends StatefulWidget {
  const ClinicDetailsPage({super.key});

  @override
  State<ClinicDetailsPage> createState() => _ClinicDetailsPageState();
}

class _ClinicDetailsPageState extends State<ClinicDetailsPage>
    with TickerProviderStateMixin {
  late TabController _tabController;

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
      body: SafeArea(
        child: Stack(
          children: [
            AnimatedBuilder(
              animation: _fadeAnimation,
              builder: (context, child) {
                return Opacity(
                  opacity: _fadeAnimation.value,
                  child: IgnorePointer(
                    ignoring: _showingPostDetail,
                    child: child,
                  ),
                );
              },
              child: Column(
                children: [
                  AppHeader(
                    title: "",
                    showMenu: true,
                    showDivider: false,
                    onWriteReview: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const WriteReviewPage(
                            clinicName: 'SSR Ayurvedic and Panchkarma Clinic',
                            address:
                                'Shop No. 51, Shalimar Building, Near Hospital, Sector 18, Noida ,Uttar Pradesh',
                          ),
                        ),
                      );
                    },
                    onReportBusiness: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ReportIssuePage(
                            clinicName: 'SSR Ayurvedic and Panchkarma Clinic',
                            address:
                                'Shop No. 51, Shalimar Building, Near Hospital, Sector 18, Noida ,Uttar Pradesh',
                          ),
                        ),
                      );
                    },
                  ),

                  // Scrollable content for image and info
                  Expanded(
                    child: NestedScrollView(
                      headerSliverBuilder: (context, innerBoxIsScrolled) {
                        return [
                          SliverToBoxAdapter(
                            child: Column(
                              children: [
                                // Clinic image
                                _buildClinicImage(),

                                // Clinic info section
                                _buildClinicInfo(),
                              ],
                            ),
                          ),
                        ];
                      },
                      body: Column(
                        children: [
                          // Tab bar
                          TabBar(
                            controller: _tabController,
                            labelColor: Colors.black,
                            unselectedLabelColor: Colors.grey,
                            indicatorColor: Colors.red,
                            tabs: const [
                              Tab(text: 'About us'),
                              Tab(text: 'Products'),
                              Tab(text: 'Gallery'),
                              Tab(text: 'Posts'),
                              Tab(text: 'Reviews'),
                            ],
                          ),
                          // Tab content
                          Expanded(
                            child: TabBarView(
                              controller: _tabController,
                              children: [
                                const SingleChildScrollView(child: Aboutus()),
                                SingleChildScrollView(
                                    child: _buildProductsTab()),
                                SingleChildScrollView(
                                    child: _buildGalleryTab()),
                                _buildPostsTab(),
                                const SingleChildScrollView(
                                    child: ReviewsList()),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (_showingPostDetail) _buildPostDetailView(),
          ],
        ),
      ),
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

  Widget _buildClinicImage() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.asset(
          'assets/images/listings/items/food_item_horizontal.png',
          width: double.infinity,
          height: 228,
          fit: BoxFit.fill,
        ),
      ),
    );
  }

  Widget _buildClinicInfo() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Clinic name

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Jiva Ayurvedic Clinic',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Icon(
                Icons.verified,
                color: Colors.green[600],
                size: 24,
              )
            ],
          ),
          const SizedBox(height: 6),

          // Address
          Text(
            'Shop No. 51, Shalimar Building, Near Hospital, Sector 18, Noida, Uttar Pradesh',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 16),

          // Rating and timing row
          Row(
            children: [
              Row(
                children: [
                  Text(
                    'Opens',
                    style: TextStyle(
                      color: Colors.green[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Text(' • Closes 9:30 pm'),
                ],
              ),
              const SizedBox(width: 8),
              const Spacer(),
              Text(
                '201 Followers',
                style: TextStyle(
                  color: Colors.red[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Opening hours

          const SizedBox(height: 16),

          // Action buttons
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFED3237),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16),
                          bottomLeft: Radius.circular(16)),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.call, size: 16),
                      SizedBox(width: 8),
                      Text('Call'),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const EnquiryPage(
                                clinicName: 'Jiva Ayurvedic Clinic',
                                category: 'Ayurvedic',
                                subCategory: 'Clinic',
                              )),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4267B2),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(
                        Radius.circular(3),
                      ),
                    ),
                  ),
                  child: const Text('Enquiry'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFED3237),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                          topRight: Radius.circular(10),
                          bottomRight: Radius.circular(10)),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.directions, size: 16),
                      SizedBox(width: 8),
                      Text('Direction'),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),
          const Row(
            children: [
              RatingItem(),
              Spacer(),
              Text(
                'Respond Rate 98%',
                style: TextStyle(
                  color: Color(0xFF909090),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildProductsTab() {
    return const ProductsList();
  }

  Widget _buildGalleryTab() {
    return const GalleryGrid();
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
