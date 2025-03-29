import 'package:flutter/material.dart';

import '../widgets/spiritual_app_bar.dart';

class SpiritualScreen extends StatelessWidget {
  const SpiritualScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const SpiritualAppBar(),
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
          const SizedBox(height: 20),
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
                    iconPath: 'assets/images/hinduism.png',
                    color: const Color(0xFFB25D4C),
                    onTap: () {},
                  ),
                  _ReligionCard(
                    title: 'SIKHISM',
                    iconPath: 'assets/images/sikhism.png',
                    color: const Color(0xFF407676),
                    onTap: () {},
                  ),
                  _ReligionCard(
                    title: 'ISLAM',
                    iconPath: 'assets/images/islam.png',
                    color: const Color(0xFF2D5240),
                    onTap: () {},
                  ),
                  _ReligionCard(
                    title: 'BUDDHISM',
                    iconPath: 'assets/images/buddhism.png',
                    color: const Color(0xFF7D4B77),
                    onTap: () {},
                  ),
                  _ReligionCard(
                    title: 'CHRISTIANITY',
                    iconPath: 'assets/images/christianity.png',
                    color: const Color(0xFFA13B3B),
                    onTap: () {},
                  ),
                  _ReligionCard(
                    title: 'JAINISM',
                    iconPath: 'assets/images/jainism.png',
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
          color: color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              iconPath,
              height: 80,
              width: 80,
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
