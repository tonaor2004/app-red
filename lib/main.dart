import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: MentalHealthHome()));
}

class MentalHealthHome extends StatelessWidget {
  const MentalHealthHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F0FF), // สีพื้นหลังม่วงอ่อน
      body: Column(
        children: [
          // ส่วนหัวด้านบน (Header)
          Container(
            padding: const EdgeInsets.only(top: 60, left: 25, right: 25, bottom: 40),
            decoration: const BoxDecoration(
              color: Color(0xFF8E97FD), // สีม่วงหลัก
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'สวัสดี, คุณผู้ใช้',
                  style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                // การ์ดแสดงสถานะจิตใจ
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.sentiment_very_satisfied, color: Colors.white, size: 40),
                      const SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('สถานะจิตใจของคุณวันนี้', style: TextStyle(color: Colors.white70, fontSize: 14)),
                          Text('ดีมาก', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ส่วนของเมนู (List of Cards)
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _buildMenuCard(
                  icon: Icons.add,
                  title: 'บันทึกสุขภาพจิต',
                  subtitle: 'บันทึกอารมณ์วันนี้',
                ),
                _buildMenuCard(
                  icon: Icons.assignment_outlined,
                  title: 'แบบประเมิน DASS-21',
                  subtitle: 'ประเมินสุขภาพจิต',
                ),
                _buildMenuCard(
                  icon: Icons.menu_book_rounded,
                  title: 'บันทึกประจำวัน',
                  subtitle: 'เขียนเรื่องราวของคุณ',
                ),
                _buildMenuCard(
                  icon: Icons.library_books_outlined,
                  title: 'บันทึกประจำวันย้อนหลัง',
                  subtitle: 'ดูบันทึกทั้งหมด',
                ),
                _buildMenuCard(
                  icon: Icons.history,
                  title: 'ประวัติการประเมิน',
                  subtitle: 'ดูกราฟย้อนหลัง',
                ),
              ],
            ),
          ),
        ],
      ),
      
      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.purple,
        unselectedItemColor: Colors.grey,
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'หน้าหลัก'),
          BottomNavigationBarItem(icon: Icon(Icons.assignment), label: 'ประเมิน'),
          BottomNavigationBarItem(icon: Icon(Icons.add_box), label: 'บันทึก'),
          BottomNavigationBarItem(icon: Icon(Icons.restore), label: 'ประวัติ'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'โปรไฟล์'),
        ],
      ),
    );
  }

  // Widget สำหรับสร้าง Card เมนูแต่ละอัน
  Widget _buildMenuCard({required IconData icon, required String title, required String subtitle}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFFF0F0FF),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: const Color(0xFF8E97FD)),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        subtitle: Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        onTap: () {
          // ใส่ action เมื่อกดที่นี่
        },
      ),
    );
  }
}