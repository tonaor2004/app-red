import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: AssessmentPage()));
}

class AssessmentPage extends StatelessWidget {
  const AssessmentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F0FF),
      body: Column(
        children: [
          // --- Header ส่วนบนพร้อมปุ่มย้อนกลับ ---
          Container(
            padding: const EdgeInsets.only(top: 50, left: 10, right: 20, bottom: 30),
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFA1A9FD), Color(0xFFC193D8)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'แบบประเมิน Dass-21',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'ประเมินสุขภาพจิตของคุณ',
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // --- ส่วนของ Card คำแนะนำ ---
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // ไอคอนสมุดจด
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0F0FF),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.assignment_rounded, color: Color(0xFF8E97FD), size: 40),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'คำแนะนำ',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'กรุณาอ่านข้อความแต่ละข้อแล้วเลือกคำตอบ\nที่ตรงกับความรู้สึกของคุณใน\n2สัปดาห์ที่ผ่านมา',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey, height: 1.5),
                    ),
                    const SizedBox(height: 30),

                    // --- ส่วนแสดงระดับคะแนน ---
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F5FF),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'ระดับคะแนน :',
                            style: TextStyle(color: Color(0xFF8E97FD), fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 15),
                          Row(
                            children: [
                              _buildScoreItem('0', 'ไม่เลย', Colors.green),
                              const SizedBox(width: 10),
                              _buildScoreItem('1', 'บางครั้ง', Colors.orangeAccent),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              _buildScoreItem('2', 'บ่อยครั้ง', Colors.orange),
                              const SizedBox(width: 10),
                              _buildScoreItem('3', 'เกือบตลอด', Colors.redAccent),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'แบบประเมินนี้มี 21 ข้อคำถาม ใช้เวลาประมาณ 5-10 นาที',
                      style: TextStyle(color: Colors.grey, fontSize: 11),
                    ),
                    const SizedBox(height: 30),

                    // ปุ่มเริ่มทำแบบประเมิน
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: () {
                          // TODO: นำทางไปหน้าข้อคำถาม
                        },
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: Ink(
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFA1A9FD), Color(0xFFC193D8)],
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Container(
                            alignment: Alignment.center,
                            child: const Text(
                              'เริ่มทำแบบประเมิน',
                              style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget สำหรับแสดงแต่ละระดับคะแนน (0, 1, 2, 3)
  Widget _buildScoreItem(String score, String label, Color color) {
    return Expanded(
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              score,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 10),
          Text(label, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}