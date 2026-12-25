// นำเข้าไลบรารี Material UI สำหรับใช้งาน Widget ต่างๆ
import 'package:material_ui/material_ui.dart';

// สร้างคลาส ex3 แบบ StatefulWidget เพราะต้องอัปเดตหน้าจอเมื่อมีการเลือกตัวเลือกใหม่
class ex3 extends StatefulWidget {
  const ex3({super.key});

  @override
  State<ex3> createState() => _ex3State();
}

class _ex3State extends State<ex3> {
  // 1. ตัวแปรเก็บค่าที่เลือกสำหรับตัวอย่าง Radio พื้นฐาน (เลือกได้เพียง 1 รายการ)
  String size = 'M';

  // 2. ตัวแปรเก็บค่าที่เลือกสำหรับตัวอย่าง RadioListTile (วิธีการชำระเงินตามสไลด์ที่ 30)
  String payment = 'cash';

  // ตัวแปรเก็บข้อความสรุปผลลัพธ์เมื่อกดปุ่มแสดงผล
  String result = '';

  // ฟังก์ชันช่วยแปลงรหัสวิธีชำระเงินเป็นข้อความภาษาไทย
  String getPaymentLabel(String value) {
    switch (value) {
      case 'cash':
        return 'เงินสด';
      case 'transfer':
        return 'โอนเงิน';
      case 'card':
        return 'บัตรเครดิต';
      default:
        return value;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Radio & RadioListTile'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- ส่วนที่ 1: Radio พื้นฐาน (ใช้ร่วมกับ RadioGroup และ Row) ---
            const Text(
              '1. ตัวอย่าง Radio พื้นฐาน (เลือกขนาดเสื้อ)',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            RadioGroup<String>(
              groupValue: size, // ค่าที่ถูกเลือกอยู่ในกลุ่มปัจจุบัน
              onChanged: (value) {
                // อัปเดตค่าและสั่งวาดหน้าจอใหม่เมื่อผู้ใช้เลือกตัวเลือกอื่น
                if (value != null) {
                  setState(() => size = value);
                }
              },
              child: const Row(
                children: [
                  Radio<String>(value: 'S'),
                  Text('S'),
                  SizedBox(width: 16),
                  Radio<String>(value: 'M'),
                  Text('M'),
                  SizedBox(width: 16),
                  Radio<String>(value: 'L'),
                  Text('L'),
                ],
              ),
            ),

            const Divider(),

            // --- ส่วนที่ 2: RadioListTile (วิธีการชำระเงิน) ---
            const Text(
              '2. ตัวอย่าง RadioListTile (วิธีการชำระเงิน)',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            RadioGroup<String>(
              groupValue: payment, // ถ้า value ของปุ่มใดตรงกับ groupValue ปุ่มนั้นจะถูกเลือก
              onChanged: (value) {
                if (value != null) {
                  setState(() => payment = value);
                }
              },
              child: const Column(
                children: [
                  RadioListTile<String>(
                    value: 'cash',
                    title: Text('เงินสด'),
                    subtitle: Text('ชำระเงินสดที่หน้าร้านหรือปลายทาง'),
                  ),
                  RadioListTile<String>(
                    value: 'transfer',
                    title: Text('โอนเงิน'),
                    subtitle: Text('โอนผ่านบัญชีธนาคารหรือพร้อมเพย์'),
                  ),
                  RadioListTile<String>(
                    value: 'card',
                    title: Text('บัตรเครดิต'),
                    subtitle: Text('รองรับ Visa / Mastercard'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ปุ่มกดสำหรับสรุปค่าที่เลือกทั้งหมด
            Center(
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    result =
                        'ขนาดเสื้อที่เลือก: $size\n'
                        'วิธีการชำระเงิน: ${getPaymentLabel(payment)}';
                  });
                },
                child: const Text('แสดงผลที่เลือก'),
              ),
            ),

            const SizedBox(height: 16),

            // แสดงผลลัพธ์เมื่อมีข้อความ
            if (result.isNotEmpty)
              Text(result, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}