import 'package:flutter/material.dart';

import '../models/UtsavVoucher.dart';
import 'VoucherDetailPage.dart';

class MyVouchersPage extends StatefulWidget {
  const MyVouchersPage({super.key});

  @override
  State<MyVouchersPage> createState() => _MyVouchersPageState();
}

class _MyVouchersPageState extends State<MyVouchersPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Sample vouchers - in a real app, these would come from an API or database
  final List<UtsavVoucher> _availableVouchers = [
    UtsavVoucher(
      id: '1',
      shopName: 'SSR Ayurvedic and Panchkarma Clinic',
      shopAddress:
          'Shop No. 51, Shalimar Building, Near Hospital, Sector 18, Noida, Uttar Pradesh',
      voucherTitle: 'Gift Voucher worth Rs. 500',
      voucherValue: 500,
      status: 'available',
      quantity: 1,
    ),
    UtsavVoucher(
      id: '2',
      shopName: 'SSR Ayurvedic and Panchkarma Clinic',
      shopAddress:
          'Shop No. 51, Shalimar Building, Near Hospital, Sector 18, Noida, Uttar Pradesh',
      voucherTitle: 'Gift Voucher worth Rs. 500',
      voucherValue: 500,
      status: 'available',
      quantity: 1,
    ),
  ];

  final List<UtsavVoucher> _redeemedVouchers = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFEF3340),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'My Utsav Vouchers',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.arrow_back_ios_new,
              color: Colors.black54,
              size: 16,
            ),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.share, color: Colors.white),
            onPressed: () {},
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          indicatorWeight: 3,
          tabs: const [
            Tab(text: 'Available'),
            Tab(text: 'Redeemed'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Available vouchers tab
          _buildVouchersList(_availableVouchers),

          // Redeemed vouchers tab
          _buildVouchersList(_redeemedVouchers),
        ],
      ),
    );
  }

  Widget _buildVouchersList(List<UtsavVoucher> vouchers) {
    if (vouchers.isEmpty) {
      return const Center(
        child: Text(
          'No vouchers available',
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey,
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: vouchers.length,
      itemBuilder: (context, index) {
        final voucher = vouchers[index];
        return _buildVoucherCard(voucher);
      },
    );
  }

  Widget _buildVoucherCard(UtsavVoucher voucher) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.red.withOpacity(0.3),
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        children: [
          // Voucher content
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Voucher title
                Text(
                  voucher.voucherTitle,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),

                // Voucher quantity
                Text(
                  '₹${voucher.voucherValue.toInt()}x ${voucher.quantity} voucher(s)',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 8),

                // Shop name
                Text(
                  voucher.shopName,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 12),

                // View details button
                GestureDetector(
                  onTap: () => _viewVoucherDetail(voucher),
                  child: const Text(
                    'View Detail',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFFEF3340),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Pink voucher graphic
          Positioned(
            right: 50,
            top: 20,
            child: Transform.rotate(
              angle: -0.2,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.pink.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),

          // Left cutout
          Positioned(
            left: -5,
            top: MediaQuery.of(context).size.height * 0.2,
            child: Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                color: Color(0xFFF5F5F5),
                shape: BoxShape.circle,
              ),
            ),
          ),

          // Right cutout
          Positioned(
            right: -5,
            top: MediaQuery.of(context).size.height * 0.2,
            child: Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                color: Color(0xFFF5F5F5),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _viewVoucherDetail(UtsavVoucher voucher) {
    // If the voucher is already claimed, we can show the code directly
    final voucherToShow =
        voucher.status == 'claimed' ? voucher : voucher.claimVoucher();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => VoucherDetailPage(voucher: voucherToShow),
      ),
    );
  }
}
