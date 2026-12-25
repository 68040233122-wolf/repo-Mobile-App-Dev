import 'package:material_ui/material_ui.dart';

class ex1 extends StatefulWidget {
  const ex1({super.key});

  @override
  State<ex1> createState() => _ex1State();
}

class _ex1State extends State<ex1> {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  String message = '';

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // [แก้ไข] เปลี่ยนสีพื้นหลัง AppBar จาก inversePrimary เป็นสีม่วงเข้ม
        backgroundColor: Colors.deepPurple,
        // [เพิ่มใหม่] กำหนดสีตัวอักษรบน AppBar เป็นสีขาว และจัดหัวข้อให้อยู่กึ่งกลาง
        foregroundColor: Colors.white,
        title: const Text('Greeting App'),
        centerTitle: true,
      ),

      // [แก้ไข] เปลี่ยนจากเดิมที่ body เป็น Padding เลย มาหุ้มด้วย Container เพื่อทำพื้นหลังไล่สี
      body: Container(
        // [เพิ่มใหม่] ขยาย Container ให้เต็มความกว้างและความสูงของหน้าจอ
        width: double.infinity,
        height: double.infinity,
        // [เพิ่มใหม่] ตกแต่งพื้นหลังแบบไล่เฉดสี (Gradient) จากบนลงล่าง
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.deepPurple.shade100, // ม่วงอ่อน (ด้านบน)
              Colors.blue.shade50, // ฟ้าอ่อน (ตรงกลาง)
              Colors.white, // ขาว (ด้านล่าง)
            ],
          ),
        ),

        // [เพิ่มใหม่] ใช้ SingleChildScrollView เพื่อให้เลื่อนหน้าจอได้ ไม่เกิดแถบเหลืองดำตอนแป้นพิมพ์เด้ง
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          // [เพิ่มใหม่] ใช้ Card สร้างกล่องสีขาวมีเงาและมุมโค้งมนครอบฟอร์มทั้งหมด
          child: Card(
            elevation: 6,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                // [เพิ่มใหม่] ขยายความกว้างของปุ่มและกล่องด้านในให้เต็มความกว้างของ Card
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // ช่องกรอกชื่อ
                  TextField(
                    controller: nameController,
                    // [แก้ไข] เอา const ออก เพราะมีการใช้ .shade50 และ BorderRadius.circular()
                    decoration: InputDecoration(
                      labelText: 'ชื่อ',
                      // [เพิ่มใหม่] ใส่ไอคอนรูปคนด้านหน้า และเพิ่มสีพื้นหลังอ่อนๆ ในช่องกรอก
                      prefixIcon: const Icon(Icons.person),
                      filled: true,
                      fillColor: Colors.grey.shade50,
                      // [แก้ไข] เพิ่มความโค้งมนให้กรอบสี่เหลี่ยม
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ช่องกรอกเบอร์โทรศัพท์
                  TextField(
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                    maxLength: 10,
                    // [แก้ไข] ปรับแต่งช่องกรอกให้เหมือนช่องชื่อ (เพิ่มไอคอน, พื้นหลัง, มุมโค้ง)
                    decoration: InputDecoration(
                      labelText: 'เบอร์โทรศัพท์',
                      hintText: 'เช่น 0812345678',
                      prefixIcon: const Icon(Icons.phone), // [เพิ่มใหม่] ไอคอนโทรศัพท์
                      filled: true, // [เพิ่มใหม่] เปิดใช้สีพื้นหลังช่องกรอก
                      fillColor: Colors.grey.shade50, // [เพิ่มใหม่] สีพื้นหลังเทาอ่อน
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12), // [แก้ไข] มุมโค้งมน
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ปุ่มกดสำหรับสั่งแสดงผลข้อมูล
                  ElevatedButton(
                    // [เพิ่มใหม่] ตกแต่งสีพื้นหลังปุ่ม สีตัวอักษร ความสูง และมุมโค้งของปุ่ม
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () => setState(() {
                      final name = nameController.text.trim();
                      final phone = phoneController.text.trim();
                      message = 'สวัสดี $name\nเบอร์โทรศัพท์: $phone';
                    }),
                    // [แก้ไข] เพิ่มขนาดตัวอักษรบนปุ่มเป็น 16
                    child: const Text('แสดงผล', style: TextStyle(fontSize: 16)),
                  ),
                  const SizedBox(height: 20),

                  // [แก้ไข] จากเดิมที่ใช้ Text(message) ธรรมดา เปลี่ยนเป็นแสดงกล่องสีม่วงอ่อนเฉพาะตอนที่มีข้อความแล้ว
                  if (message.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.deepPurple.shade50,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        message,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}