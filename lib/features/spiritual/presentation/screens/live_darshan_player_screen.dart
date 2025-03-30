import 'package:flutter/material.dart';
import 'package:myapp/features/spiritual/presentation/widgets/DarshanCard.dart';
import 'package:myapp/features/utsav/widgets/AppHeader.dart';

class LiveDarshanPlayerScreen extends StatefulWidget {
  final String image;
  final String title;
  final String temple;

  const LiveDarshanPlayerScreen({
    super.key,
    required this.image,
    required this.title,
    required this.temple,
  });

  @override
  State<LiveDarshanPlayerScreen> createState() =>
      _LiveDarshanPlayerScreenState();
}

class _LiveDarshanPlayerScreenState extends State<LiveDarshanPlayerScreen> {
  final String currentDate = '10-Mar-2025';

  final List<Map<String, String>> _darshanList = [
    {
      'image': 'assets/images/spiritual/darshan.png',
      'title': 'Morning Aarti',
      'temple': 'Sai Baba Temple',
    },
    {
      'image': 'assets/images/spiritual/darshan.png',
      'title': 'Evening Aarti',
      'temple': 'Iskon Temple',
    },
    {
      'image': 'assets/images/spiritual/darshan.png',
      'title': 'Noon Aarti',
      'temple': 'Shiva Temple',
    },
  ];

  void _selectDarshan(Map<String, String> darshan) {
    // Replace the current view with the selected darshan
    setState(() {
      // Update the current player with selected darshan data
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppHeader(
              title: 'Live Darshan',
            ),
            // Video player section
            Stack(
              children: [
                // Video player
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(16),
                      bottomRight: Radius.circular(16),
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                    ),
                    child: Image.asset(
                      widget.image,
                      width: double.infinity,
                      height: 400,
                      fit: BoxFit.cover,
                    ),
                  ),
                )
              ],
            ),

            // Content section
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Live indicator and date
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Live indicator
                      Row(
                        children: [
                          Container(
                            width: 10,
                            height: 10,
                            decoration: const BoxDecoration(
                              color: Colors.green,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          const Text(
                            'Live',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),

                      // Date
                      Text(
                        'Live $currentDate',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Title and temple
                  Text(
                    widget.title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    widget.temple,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF909090),
                      fontWeight: FontWeight.w400,
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Donate and share buttons
                  Row(
                    children: [
                      // Donate button
                      ElevatedButton.icon(
                        onPressed: () {},
                        icon: Image.asset(
                          'assets/images/donation.png',
                          width: 24,
                          height: 24,
                        ),
                        label: const Text('Donate Now'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFFF2D1),
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(
                            vertical: 16,
                            horizontal: 24,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                      ),

                      const Spacer(),

                      // Share button
                      Container(
                        child: const Icon(
                          Icons.share,
                          color: Colors.grey,
                          size: 24,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  const Divider(
                    color: Color(0xFFE0E0E0),
                    thickness: 1,
                  ),
                  const SizedBox(height: 16),

                  const Text(
                    'More Live Darshans',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Constrain the height of the ListView
                  SizedBox(
                    height: 300, // Fixed height for the ListView
                    child: ListView.separated(
                      padding: const EdgeInsets.only(top: 8, bottom: 16),
                      itemCount: _darshanList.length,
                      shrinkWrap: true,
                      physics: const ClampingScrollPhysics(),
                      separatorBuilder: (context, index) => const Divider(
                        color: Color(0xFFEEEEEE),
                        height: 1,
                        thickness: 1,
                        indent: 16,
                        endIndent: 16,
                      ),
                      itemBuilder: (context, index) {
                        final darshan = _darshanList[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 0, vertical: 12),
                          child: DarshanCard(
                            image: darshan['image'] ?? '',
                            title: darshan['title'] ?? '',
                            temple: darshan['temple'] ?? '',
                            onTap: () {
                              setState(() {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        LiveDarshanPlayerScreen(
                                      image: darshan['image'] ?? '',
                                      title: darshan['title'] ?? '',
                                      temple: darshan['temple'] ?? '',
                                    ),
                                  ),
                                );
                              });
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
