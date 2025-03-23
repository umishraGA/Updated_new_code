
import 'package:flutter/material.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top,
        bottom: 8,
        left: 16,
        right: 16,
      ),
      color: Colors.white,
      child: Column(
        children: [
          Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: const Color(0xFFBB9F9F)),
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.all(8),
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: const Icon(
                    Icons.arrow_back_ios_new,
                    color: Color(0xFFBB9F9F),
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Apparel & Fashion',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        Icon(
                          Icons.arrow_drop_down,
                          color: Colors.black,
                        ),
                      ],
                    ),
                    Text(
                      'Mattyari,Lucknow - 226028',
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF909090),
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.search,
                color: Color(0xFF909090),
                size: 28,
              ),
              const SizedBox(width: 16),
              const Icon(
                Icons.share,
                color: Color(0xFF909090),
                size: 28,
              ),
            ],
          ),
          const Divider(
            color: Color(0xFF909090),
          ),
        ],
      ),
    );
  }
}