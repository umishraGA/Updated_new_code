import 'package:flutter/material.dart';
import 'package:myapp/features/utsav/widgets/AppHeader.dart';

class PanchangDetailsScreen extends StatefulWidget {
  const PanchangDetailsScreen({super.key});

  @override
  State<PanchangDetailsScreen> createState() => _PanchangDetailsScreenState();
}

class _PanchangDetailsScreenState extends State<PanchangDetailsScreen> {
  String selectedDate = 'Monday 24 March 2025';
  String selectedLocation = 'Lucknow, Uttar Pradesh';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const AppHeader(title: 'Panchang Details'),
            const SizedBox(height: 16),

            // Location
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                selectedLocation,
                style: const TextStyle(
                  fontSize: 16,
                  color: Color(0xFFEF3340),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            // Date Selector
            Container(
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF2D1D50),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.chevron_left, color: Colors.white),
                    onPressed: () {
                      // Handle previous date
                    },
                  ),
                  Text(
                    selectedDate,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.chevron_right, color: Colors.white),
                    onPressed: () {
                      // Handle next date
                    },
                  ),
                ],
              ),
            ),

            // Tithi Section
            _buildSection(
              'Tithi:',
              [
                _buildTimeRow('Dashami', '24th 05:38 am to 25th 05:05 am'),
                _buildTimeRow('Ekadashi', '25th 05:05 am to 26th 03:45 am'),
              ],
            ),

            // Auspicious Section
            _buildSection(
              'Auspicious',
              [
                _buildMultiTimeRow([
                  TimeInfo('Abhijit Muhurat', '24th 11:48 am to 24th 12:36 pm'),
                  TimeInfo('Amrit Kaal', '24th 09:59 pm to 24th 11:35 pm'),
                  TimeInfo('Brahma Muhurat', '24th 04:32 am to 24th 05:20 am'),
                ]),
              ],
              isAuspicious: true,
            ),

            // Inauspicious Section
            _buildSection(
              'Inauspicious',
              [
                _buildMultiTimeRow([
                  TimeInfo('Rahu', '24th 07:40 am to 24th 09:10 am'),
                  TimeInfo('Yamaganda', '24th 10:41 pm to 24th 12:12 pm'),
                  TimeInfo('Gulika', '24th 01:43 pm to 24th 03:13 pm'),
                ]),
                _buildMultiTimeRow([
                  TimeInfo('Dur Muhurat', '24th 12:36 pm to 24th 01:24 pm'),
                  TimeInfo('Varjyam', '24th 12:21 pm to 24th 01:58 pm'),
                ]),
                _buildTimeRow('', '24th 03:01 pm to 24th 03:50 pm'),
              ],
              isInauspicious: true,
            ),

            // Nakshatra Section
            _buildSection(
              'Nakshatra',
              [
                // _buildTimeRow(
                //     'Uttara Ashadha', '24th 04:18 am to 25th 04:26 am'),
                _buildTimeRow('Shravana', '25th 04:26 am to 26th 03:49 am'),
              ],
            ),

            // Yoga Section
            _buildSection(
              'Yoga',
              [
                _buildTimeRow('Parigha', '23rd 05:58 pm to 24th 04:44 pm'),
                _buildTimeRow('Siva', '24th 04:44 pm to 25th 02:53 pm'),
              ],
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children,
      {bool isAuspicious = false, bool isInauspicious = false}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: isAuspicious
                        ? const Color(0xFF4CAF50)
                        : isInauspicious
                            ? const Color(0xFFEF3340)
                            : const Color(0xFFEF3340),
                  ),
                ),
                if (isAuspicious || isInauspicious)
                  Container(
                    width: 8,
                    height: 8,
                    margin: const EdgeInsets.only(left: 8),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isAuspicious
                          ? const Color(0xFF4CAF50)
                          : const Color(0xFFEF3340),
                    ),
                  ),
              ],
            ),
          ),
          ...children,
        ],
      ),
    );
  }

  Widget _buildTimeRow(String title, String time) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        children: [
          if (title.isNotEmpty)
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          if (title.isNotEmpty) const SizedBox(width: 8),
          Text(
            time,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}

class TimeInfo {
  final String title;
  final String time;

  TimeInfo(this.title, this.time);
}

Widget _buildMultiTimeRow(List<TimeInfo> timeInfos) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    child: Row(
      children: timeInfos.map((info) {
        return Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                info.title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                info.time,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    ),
  );
}
