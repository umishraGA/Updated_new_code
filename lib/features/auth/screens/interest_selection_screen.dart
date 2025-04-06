import 'package:flutter/material.dart';

import 'success_screen.dart';

class Interest {
  final String name;
  final String imageUrl;
  final String followerCount;
  bool isSelected;

  Interest({
    required this.name,
    required this.imageUrl,
    required this.followerCount,
    this.isSelected = false,
  });
}

class InterestSelectionScreen extends StatefulWidget {
  const InterestSelectionScreen({super.key});

  @override
  State<InterestSelectionScreen> createState() =>
      _InterestSelectionScreenState();
}

class _InterestSelectionScreenState extends State<InterestSelectionScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  final List<Interest> _interests = [
    Interest(
      name: 'HEALTHCARE',
      imageUrl: 'assets/images/spiritual/article_image.png',
      followerCount: '10K Followers',
    ),
    Interest(
      name: 'SPIRITUALITY',
      imageUrl: 'assets/images/spiritual/aarti.png',
      followerCount: '8.5K Followers',
    ),
    Interest(
      name: 'WELLNESS',
      imageUrl: 'assets/images/spiritual/aarti.png',
      followerCount: '12K Followers',
    ),
    Interest(
      name: 'BUDDHISM',
      imageUrl: 'assets/images/spiritual/budhism.png',
      followerCount: '7K Followers',
    ),
    Interest(
      name: 'FESTIVALS',
      imageUrl: 'assets/images/spiritual/festivals.png',
      followerCount: '15K Followers',
    ),
    Interest(
      name: 'MEDITATION',
      imageUrl: 'assets/images/spiritual/hanuman.png',
      followerCount: '9K Followers',
    ),
    Interest(
      name: 'HINDUISM',
      imageUrl: 'assets/images/spiritual/hinduism.png',
      followerCount: '11K Followers',
    ),
    Interest(
      name: 'ISLAM',
      imageUrl: 'assets/images/spiritual/islam.png',
      followerCount: '10K Followers',
    ),
  ];

  int get _selectedCount =>
      _interests.where((interest) => interest.isSelected).length;
  bool get _canContinue => _selectedCount >= 3;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: IconButton(
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Icon(Icons.arrow_back,
                  color: Color(0xFF426DB3), size: 20),
            ),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        centerTitle: true,
        title: Column(
          children: [
            const Text(
              'Tell Us What You Love',
              style: TextStyle(
                color: Color(0xFF333333),
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Selected: $_selectedCount of 3 required',
              style: TextStyle(
                color: _selectedCount >= 3
                    ? const Color(0xFF4CAF50)
                    : Colors.grey.shade600,
                fontSize: 12,
                fontWeight:
                    _selectedCount >= 3 ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
        toolbarHeight: 80,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Text(
              'Choose at least 3 interests, and we\'ll curate the best content for your feed.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade700,
                fontSize: 14,
                height: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              physics: const BouncingScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.85,
              ),
              itemCount: _interests.length,
              itemBuilder: (context, index) {
                final interest = _interests[index];
                return _buildInterestItem(interest, index);
              },
            ),
          ),
          _buildBottomBar(),
        ],
      ),
    );
  }

  Widget _buildInterestItem(Interest interest, int index) {
    final isSelected = interest.isSelected;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFEFF6FE) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isSelected ? 0.1 : 0.05),
            blurRadius: isSelected ? 10 : 5,
            offset: const Offset(0, 2),
            spreadRadius: isSelected ? 1 : 0,
          ),
        ],
        border: Border.all(
          color: isSelected ? const Color(0xFF426DB3) : Colors.grey.shade200,
          width: 2,
        ),
      ),
      child: InkWell(
        onTap: () {
          setState(() {
            interest.isSelected = !interest.isSelected;
            if (interest.isSelected) {
              _animationController.forward(from: 0.0);
            }
          });
        },
        borderRadius: BorderRadius.circular(16),
        splashColor: const Color(0x20426DB3),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: double.infinity,
                    height: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(
                        image: AssetImage(interest.imageUrl),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  if (isSelected)
                    Container(
                      width: double.infinity,
                      height: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: const Color(0x66426DB3),
                      ),
                      child: const Icon(
                        Icons.check_circle,
                        color: Colors.white,
                        size: 40,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                interest.name,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                  color: isSelected ? const Color(0xFF426DB3) : Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(
                    Icons.people,
                    size: 14,
                    color: Colors.grey.shade500,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    interest.followerCount,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            offset: const Offset(0, -4),
            blurRadius: 16,
          ),
        ],
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _selectedCount >= 3
                ? 'Great! You\'ve selected $_selectedCount interests'
                : 'Please select ${3 - _selectedCount} more interest${3 - _selectedCount == 1 ? '' : 's'}',
            style: TextStyle(
              fontSize: 14,
              color: _selectedCount >= 3
                  ? const Color(0xFF4CAF50)
                  : Colors.grey.shade600,
              fontWeight:
                  _selectedCount >= 3 ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: _canContinue
                  ? () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SuccessScreen(),
                        ),
                      );
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF426DB3),
                disabledBackgroundColor:
                    const Color(0xFF426DB3).withOpacity(0.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 0,
              ),
              child: Text(
                _canContinue ? 'Continue' : 'Select at least 3 interests',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
