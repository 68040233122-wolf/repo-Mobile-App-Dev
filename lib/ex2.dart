// นำเข้าไลบรารี Material UI สำหรับใช้งาน Widget ต่างๆ
import 'package:material_ui/material_ui.dart';

// สร้างคลาส ex2 แบบ StatefulWidget เพราะต้องอัปเดตสถานะเมื่อมีการติ๊กเลือก
class ex2 extends StatefulWidget {
  const ex2({super.key});

  @override
  State<ex2> createState() => _ex2State();
}

class _ex2State extends State<ex2> {
  // 1. ตัวแปรสถานะสำหรับ Checkbox ทั่วไป
  bool rememberMe = false;

  // 2. ตัวแปรสถานะสำหรับ CheckboxListTile เดี่ยว (ยอมรับเงื่อนไข)
  bool accepted = false;

  // 3. Map เก็บสถานะสำหรับ CheckboxListTile หลายรายการ (งานอดิเรก)
  final Map<String, bool> hobbies = {
    'อ่านหนังสือ': false,
    'กีฬา': false,
    'ดนตรี': false,
  };

  // ตัวแปรเก็บข้อความผลลัพธ์เมื่อกดปุ่มแสดงผล
  String result = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Checkbox & CheckboxListTile'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- ส่วนที่ 1: Checkbox พื้นฐาน (จัดวางคู่กับ Text ด้วย Row) ---
            const Text(
              '1. ตัวอย่าง Checkbox พื้นฐาน',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Row(
              children: [
                Checkbox(
                  value: rememberMe, // สถานะปัจจุบัน (true / false)
                  onChanged: (value) {
                    // เรียก setState() เพื่ออัปเดตหน้าจอทุกครั้งที่ค่าเปลี่ยน
                    setState(() => rememberMe = value ?? false);
                  },
                ),
                const Text('จำการเข้าสู่ระบบ'),
              ],
            ),

            const Divider(),

            // --- ส่วนที่ 2: CheckboxListTile เดี่ยว (การยอมรับเงื่อนไข) ---
            const Text(
              '2. ตัวอย่าง CheckboxListTile (ยอมรับเงื่อนไข)',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            CheckboxListTile(
              title: const Text('ยอมรับเงื่อนไข'),
              value: accepted, // สถานะปัจจุบัน
              activeColor: Colors.green, // สีเมื่อถูกเลือก
              onChanged: (value) {
                setState(() => accepted = value ?? false);
              },
            ),

            const Divider(),

            // --- ส่วนที่ 3: CheckboxListTile หลายรายการด้วย Map ---
            const Text(
              '3. เลือกหลายรายการ (งานอดิเรก)',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            // วนลูปสร้าง CheckboxListTile จาก Key ใน Map
            ...hobbies.keys.map(
              (name) => CheckboxListTile(
                title: Text(name),
                value: hobbies[name]!,
                onChanged: (value) {
                  setState(() => hobbies[name] = value ?? false);
                },
              ),
            ),

            const SizedBox(height: 16),

            // ปุ่มกดสำหรับสรุปค่าที่เลือกทั้งหมด
            Center(
              child: ElevatedButton(
                onPressed: () {
                  // ดึงเฉพาะรายการงานอดิเรกที่ถูกเลือก (value เป็น true)
                  final selectedHobbies = hobbies.entries
                      .where((e) => e.value)
                      .map((e) => e.key)
                      .toList();

                  setState(() {
                    result =
                        'จำการเข้าสู่ระบบ: ${rememberMe ? "ใช่" : "ไม่"}\n'
                        'ยอมรับเงื่อนไข: ${accepted ? "ยอมรับ" : "ยังไม่ยอมรับ"}\n'
                        'งานอดิเรกที่เลือก: ${selectedHobbies.isEmpty ? "ไม่ได้เลือก" : selectedHobbies.join(", ")}';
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