import 'package:flutter/material.dart';
import 'package:myapp/features/utsav/widgets/AppHeader.dart';

import '../models/UtsavVoucher.dart';
import 'VoucherDetailPage.dart';

class MyUtsavVouchersPage extends StatefulWidget {
  const MyUtsavVouchersPage({super.key});

  @override
  State<MyUtsavVouchersPage> createState() => _MyUtsavVouchersPageState();
}

class _MyUtsavVouchersPageState extends State<MyUtsavVouchersPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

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
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Custom App Bar with back button and title
            Container(
              color: Colors.white,
              child: Column(
                children: [
                  const AppHeader(
                    title: 'My Utsav Vouchers',
                    showDivider: true,
                  ),
                  // Tab Bar
                  TabBar(
                    controller: _tabController,
                    labelColor: Colors.red,
                    unselectedLabelColor: Colors.black,
                    indicatorColor: Colors.red,
                    indicatorSize: TabBarIndicatorSize.tab,
                    indicatorWeight: 3,
                    tabs: const [
                      Tab(text: 'Available'),
                      Tab(text: 'Redeemed'),
                    ],
                  ),
                ],
              ),
            ),

            // Tab Bar View
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildAvailableVouchersTab(),
                  _buildRedeemedVouchersTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvailableVouchersTab() {
    return ListView(
      padding: const EdgeInsets.only(top: 16),
      children: [
        _buildVoucherCard(
          title: 'Gift Voucher worth Rs. 500',
          quantity: '1 voucher(s)',
          shopName: 'SSR Ayurvedic and Panchkarma Clinic',
          onTap: () {
            // Navigate to voucher detail page
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => VoucherDetailPage(
                  voucher: UtsavVoucher(
                    id: '1',
                    shopName: 'SSR Ayurvedic and Panchkarma Clinic',
                    shopAddress: 'Shop No. 123, Example Street',
                    voucherTitle: 'Gift Voucher worth Rs. 500',
                    voucherValue: 500,
                    status: 'available',
                    voucherCode: "0091993",
                    voucherPin: "123456",
                    claimedDate: DateTime.now(),
                    quantity: 1,
                    expiryDate: DateTime.now().add(const Duration(days: 30)),
                  ),
                ),
              ),
            );
          },
        ),
        _buildVoucherCard(
          title: 'Gift Voucher worth Rs. 500',
          quantity: '1 voucher(s)',
          shopName: 'SSR Ayurvedic and Panchkarma Clinic',
          onTap: () {
            // Navigate to voucher detail page
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => VoucherDetailPage(
                  voucher: UtsavVoucher(
                    id: '1',
                    shopName: 'SSR Ayurvedic and Panchkarma Clinic',
                    shopAddress: 'Shop No. 123, Example Street',
                    voucherTitle: 'Gift Voucher worth Rs. 500',
                    voucherValue: 500,
                    status: 'available',
                    voucherCode: "0091993",
                    voucherPin: "123456",
                    claimedDate: DateTime.now(),
                    quantity: 1,
                    expiryDate: DateTime.now().add(const Duration(days: 30)),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildRedeemedVouchersTab() {
    return ListView(
      padding: const EdgeInsets.only(top: 16),
      children: [
        _buildVoucherCard(
          title: 'Gift Voucher worth Rs. 500',
          quantity: '1 voucher(s)',
          shopName: 'SSR Ayurvedic and Panchkarma Clinic',
          isRedeemed: true,
          onTap: () {
            // Navigate to voucher detail page
          },
        ),
      ],
    );
  }

  Widget _buildVoucherCard({
    required String title,
    required String quantity,
    required String shopName,
    bool isRedeemed = false,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  'assets/images/utsav/banners/discount_offer_card.png',
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.fill,
                ),
              ),

              // Content
              Padding(
                padding: const EdgeInsets.only(
                    left: 30, right: 16, top: 16, bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      quantity,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      shopName,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (isRedeemed) ...[
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          'Redeemed',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                    if (!isRedeemed) ...[
                      GestureDetector(
                        onTap: onTap,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          child: const Text(
                            'View Details',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.red,
                              fontWeight: FontWeight.w500,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
