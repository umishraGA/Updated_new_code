import 'package:flutter/material.dart';
import 'package:myapp/features/utsav/views/MyUtsavVouchersPage.dart';
import 'package:myapp/features/utsav/widgets/AppHeader.dart';
import 'package:provider/provider.dart';

import '../models/UtsavVoucher.dart';
import '../providers/UtsavVoucherProvider.dart';

class OrderSummaryPage extends StatelessWidget {
  final UtsavVoucher voucher;

  const OrderSummaryPage({
    super.key,
    required this.voucher,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      body: Column(
        children: [
          const AppHeader(
            title: 'Order Summary',
          ),
          // Shop details
          Container(
            padding: const EdgeInsets.symmetric(vertical: 20),
            width: double.infinity,
            color: Colors.white,
            child: Column(
              children: [
                Text(
                  voucher.shopName,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Text(
                    voucher.shopAddress,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Voucher details card
          _buildVoucherCard(context),

          const SizedBox(
            height: 30,
          ),

          // Claim voucher button
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              // width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () => _claimVoucher(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFEF3340),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Claim Voucher',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),

          // Terms and conditions
          Padding(
            padding: const EdgeInsets.only(bottom: 24),
            child: GestureDetector(
              onTap: () {
                // Show terms and conditions dialog
                _showTermsDialog(context);
              },
              child: const Text(
                'Terms & Conditions',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFFEF3340),
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVoucherCard(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Stack(
          children: [
            // Background image
            Positioned.fill(
              child: Image.asset(
                'assets/images/utsav/banners/discount_offer_card_inner.png',
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.fill,
              ),
            ),

            // Semi-transparent overlay for better text readability

            // Voucher content
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Voucher title and amount
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          voucher.voucherTitle,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                            shadows: [
                              Shadow(
                                offset: Offset(0, 0.5),
                                blurRadius: 1.0,
                                color: Color.fromARGB(50, 0, 0, 0),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Text(
                        '₹${voucher.voucherValue.toInt()}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                          shadows: [
                            Shadow(
                              offset: Offset(0, 0.5),
                              blurRadius: 1.0,
                              color: Color.fromARGB(50, 0, 0, 0),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Voucher quantity
                  Row(
                    children: [
                      Text(
                        '₹${voucher.voucherValue.toInt()}x ${voucher.quantity} voucher(s)',
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.black54,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),

                  // const Divider(height: 32, color: Colors.black26),

                  const SizedBox(height: 70),

                  // To pay amount
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'To pay',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      Text(
                        '₹${voucher.voucherValue.toInt()}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _claimVoucher(BuildContext context) {
    // Use the provider to claim the voucher
    try {
      // Claim the voucher directly without provider
      final claimedVoucher = voucher.claimVoucher();

      // Add to claimed vouchers in the provider
      Provider.of<UtsavVoucherProvider>(context, listen: false)
          .addAvailableVoucher(claimedVoucher);

      // Show a success message
      // ScaffoldMessenger.of(context).showSnackBar(
      //   const SnackBar(
      //     content: Text('Voucher claimed successfully!'),
      //     backgroundColor: Colors.green,
      //   ),
      // );

      // Navigate to voucher detail page
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const MyUtsavVouchersPage(),
        ),
      );
    } catch (e) {
      // Show an error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to claim voucher: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _showTermsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Terms and Conditions'),
          content: const SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('1. Voucher is valid until the expiry date mentioned.'),
                SizedBox(height: 8),
                Text('2. Voucher can only be used once and is non-refundable.'),
                SizedBox(height: 8),
                Text(
                    '3. Voucher cannot be used in conjunction with other offers.'),
                SizedBox(height: 8),
                Text(
                    '4. Management reserves the right to modify terms without prior notice.'),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }
}
