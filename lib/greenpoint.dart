import 'package:flutter/material.dart';

void main() {
  runApp(const GreenPointApp());
}

class GreenPointApp extends StatelessWidget {
  const GreenPointApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GreenPoint Profile',
      theme: ThemeData(
        primaryColor: const Color(0xFF228B22),
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        fontFamily: 'Prompt', // แนะนำให้เพิ่มฟอนต์ Prompt ใน pubspec.yaml หากต้องการให้เหมือนเป๊ะ
      ),
      home: const ProfileScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildHeader(),
              _buildProfileCard(),
              _buildMascotBanner(),
              _buildStreakSection(),
              _buildAchievementsSection(),
              _buildHistorySection(),
              const SizedBox(height: 20), // เผื่อระยะด้านล่าง
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Row(
            children: [
              Icon(Icons.eco, color: Color(0xFF228B22), size: 28),
              SizedBox(width: 8),
              Text(
                'GreenPoint',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF228B22),
                ),
              ),
            ],
          ),
          Stack(
            children: [
              const Icon(Icons.notifications_none, size: 28),
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProfileCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Stack(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFD4EFDF), width: 3),
                  image: const DecorationImage(
                    // ดึงรูป Cutie.jpg จากโฟลเดอร์ assets
                    image: AssetImage('assets/Cutie.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
                  ),
                  child: const Icon(Icons.camera_alt, size: 14, color: Colors.black54),
                ),
              ),
            ],
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      'Ms. G',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8F5E9),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.eco, size: 12, color: Color(0xFF2E7D32)),
                          SizedBox(width: 4),
                          Text(
                            'Level 5',
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF2E7D32)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                const Text(
                  'รักษ์โลกในแบบของเรา 🌿',
                  style: TextStyle(fontSize: 13, color: Colors.black54),
                ),
                const SizedBox(height: 8),
                RichText(
                  text: const TextSpan(
                    style: TextStyle(fontFamily: 'Prompt'),
                    children: [
                      TextSpan(
                        text: '350 XP ',
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF2E7D32)),
                      ),
                      TextSpan(
                        text: '/ 500 XP',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                LinearProgressIndicator(
                  value: 350 / 500,
                  backgroundColor: Colors.grey[300],
                  color: const Color(0xFF4CAF50),
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(3),
                ),
                const SizedBox(height: 4),
                const Text(
                  'อีก 150 XP เพื่อเลื่อนเป็น Level 6',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMascotBanner() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F8F3),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Text('👾', style: TextStyle(fontSize: 40)), // ไอคอนตัวแทน Mascot
          const SizedBox(width: 15),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 5)
                ],
              ),
              child: const Text(
                'ยอดเยี่ยมมาก! คุณกำลังช่วยโลก ไปพร้อมกับสร้างสิ่งดีๆ ให้ตัวเอง',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStreakSection() {
    return _buildSectionContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  color: Color(0xFFE8F5E9),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.local_fire_department, color: Color(0xFF4CAF50)),
              ),
              const SizedBox(width: 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('ใช้แอปต่อเนื่อง',
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(fontFamily: 'Prompt', color: Colors.black),
                      children: [
                        TextSpan(
                            text: '12 ',
                            style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF2E7D32))),
                        TextSpan(text: 'วัน'),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 5),
          const Text('เก่งมาก! รักษ์โลกอย่างต่อเนื่อง',
              style: TextStyle(fontSize: 12, color: Colors.black54)),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildDayItem('จ.', true),
              _buildDayItem('อ.', true),
              _buildDayItem('พ.', true),
              _buildDayItem('พฤ.', true),
              _buildDayItem('ศ.', true),
              _buildDayItem('ส.', true),
              _buildDayItem('อา.', false),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDayItem(String day, bool isChecked) {
    return Column(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: isChecked ? const Color(0xFF4CAF50) : Colors.grey[300],
            shape: BoxShape.circle,
          ),
          child: isChecked
              ? const Icon(Icons.check, size: 16, color: Colors.white)
              : null,
        ),
        const SizedBox(height: 5),
        Text(day, style: const TextStyle(fontSize: 11, color: Colors.black54)),
      ],
    );
  }

  Widget _buildAchievementsSection() {
    return _buildSectionContainer(
      child: Column(
        children: [
          _buildSectionHeader('Achievements'),
          const SizedBox(height: 15),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildAchievementBadge(Icons.eco, 'Eco Starter', const Color(0xFFE8DBBA), const Color(0xFFD7B565), false),
                const SizedBox(width: 15),
                _buildAchievementBadge(Icons.shopping_bag, 'Green Shopper', const Color(0xFFE8DBBA), const Color(0xFFD7B565), false),
                const SizedBox(width: 15),
                _buildAchievementBadge(Icons.location_on, 'Eco Explorer', Colors.grey[200]!, Colors.grey[400]!, false),
                const SizedBox(width: 15),
                _buildAchievementBadge(Icons.card_giftcard, 'No Plastic', const Color(0xFFFFF59D), const Color(0xFFFFD54F), false),
                const SizedBox(width: 15),
                _buildAchievementBadge(Icons.lock, 'Eco Hero', Colors.grey[100]!, Colors.grey[300]!, true),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementBadge(IconData icon, String title, Color bgColor, Color borderColor, bool isLocked) {
    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: bgColor,
            shape: BoxShape.circle,
            border: Border.all(color: borderColor, width: 2),
          ),
          child: Icon(
            icon,
            color: isLocked ? Colors.grey[400] : const Color(0xFF4CAF50),
            size: 24,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildHistorySection() {
    return _buildSectionContainer(
      child: Column(
        children: [
          _buildSectionHeader('ประวัติการทำรายการ'),
          const SizedBox(height: 10),
          _buildHistoryItem(Icons.qr_code_scanner, 'สแกน QR code ที่ร้านกระเจี๊ยบ', '02/09/2568 • 14:32 • Cha-ji Coffee', '+10 XP', true),
          _buildHistoryItem(Icons.qr_code_scanner, 'สแกน QR code ที่ร้านลูกชิ้นอ้วน', '01/09/2568 • 10:18 • ร้านลูกชิ้นอ้วน', '+5 XP', true),
          _buildHistoryItem(Icons.card_giftcard, 'แลกกระบอกน้ำตราหมี', '03/08/2568 • 17:45 • GreenPoint Shop', '-50 XP', false),
          _buildHistoryItem(Icons.star_border, 'โบนัสกิจกรรม แต้ม x2', '28/07/2568 • 09:20 • งาน Green Life', '+20 XP', true),
        ],
      ),
    );
  }

  Widget _buildHistoryItem(IconData icon, String title, String subtitle, String points, bool isPositive) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isPositive ? const Color(0xFFF1F8F3) : const Color(0xFFFFEBEE),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: isPositive ? const Color(0xFF4CAF50) : Colors.red,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(fontSize: 11, color: Colors.grey)),
              ],
            ),
          ),
          Row(
            children: [
              Text(
                points,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: isPositive ? const Color(0xFF4CAF50) : Colors.red,
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right, size: 16, color: Colors.grey),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionContainer({required Widget child}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildSectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const Row(
          children: [
            Text('ดูทั้งหมด',
                style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF2E7D32),
                    fontWeight: FontWeight.w500)),
            SizedBox(width: 4),
            Icon(Icons.chevron_right, size: 14, color: Color(0xFF2E7D32)),
          ],
        ),
      ],
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF2E7D32),
        unselectedItemColor: Colors.grey,
        currentIndex: 3, // ตั้งค่าให้เมนู Profile เป็น active
        selectedFontSize: 11,
        unselectedFontSize: 11,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.storefront_outlined), label: 'Partner Store'),
          BottomNavigationBarItem(icon: Icon(Icons.qr_code_scanner), label: 'Scan'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}