import 'package:flutter/material.dart';
import 'package:myapp/features/common/widgets/TopAppBarCustom.dart';

class SpiritualScreen extends StatelessWidget {
  const SpiritualScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const TopAppBarCustom(),
          const SizedBox(height: 20),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'CHOOSE YOUR PRACTICE RELIGION',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                children: [
                  _ReligionCard(
                    title: 'HINDUISM',
                    iconPath: 'assets/images/spiritual/hinduism.png',
                    color: const Color(0xFFB25D4C),
                    onTap: () {
                      Navigator.pushNamed(context, '/spiritual/hinduism');
                    },
                  ),
                  _ReligionCard(
                    title: 'SIKHISM',
                    iconPath: 'assets/images/spiritual/sikhism.png',
                    color: const Color(0xFF407676),
                    onTap: () {},
                  ),
                  _ReligionCard(
                    title: 'ISLAM',
                    iconPath: 'assets/images/spiritual/islam.png',
                    color: const Color(0xFF2D5240),
                    onTap: () {},
                  ),
                  _ReligionCard(
                    title: 'BUDDHISM',
                    iconPath: 'assets/images/spiritual/budhism.png',
                    color: const Color(0xFF7D4B77),
                    onTap: () {},
                  ),
                  _ReligionCard(
                    title: 'CHRISTIANITY',
                    iconPath: 'assets/images/spiritual/christianity.png',
                    color: const Color(0xFFA13B3B),
                    onTap: () {},
                  ),
                  _ReligionCard(
                    title: 'JAINISM',
                    iconPath: 'assets/images/spiritual/jainism.png',
                    color: const Color(0xFF6B4B3B),
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReligionCard extends StatelessWidget {
  final String title;
  final String iconPath;
  final Color color;
  final VoidCallback onTap;

  const _ReligionCard({
    required this.title,
    required this.iconPath,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          // color: color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Image.asset(
              iconPath,
              height: 180,
              width: 180,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
