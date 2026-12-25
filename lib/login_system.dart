// นำเข้าไลบรารี Material UI สำหรับใช้งาน Widget ต่างๆ
import 'package:material_ui/material_ui.dart';

// สร้างคลาส LoginSystem แบบ StatefulWidget เพราะมีการจัดการ Form, Controller และสถานะซ่อนรหัสผ่าน
class LoginSystem extends StatefulWidget {
  const LoginSystem({super.key});

  @override
  State<LoginSystem> createState() => _LoginSystemState();
}

class _LoginSystemState extends State<LoginSystem> {
  // กุญแจเชื่อมต่อ Form สำหรับสั่งตรวจสอบ (validate) และล้างสถานะ Error (reset)
  final formKey = GlobalKey<FormState>();

  // Controller สำหรับอ่านและล้างข้อความในช่อง Username และ Password
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  // ตัวแปรควบคุมการซ่อน/แสดงรหัสผ่าน (true = ซ่อนเป็นจุด, false = แสดงข้อความ)
  bool hidePassword = true;

  // ข้อมูลสำหรับทดสอบเข้าสู่ระบบตามโจทย์ข้อที่ 3
  static const String validUsername = 'Thitsadee122';
  static const String validPassword = 'Kongnok680';

  // คืนทรัพยากรของ Controller เมื่อปิดหน้าจอเพื่อป้องกัน Memory Leak
  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  // ฟังก์ชันตรวจสอบข้อมูลเมื่อกดปุ่ม Login
  void login() {
    // 1. ปิดแป้นพิมพ์ก่อนประมวลผล
    FocusScope.of(context).unfocus();

    // 2. ตรวจสอบเงื่อนไขใน TextFormField ทุกช่อง (ห้ามว่าง)
    if (!formKey.currentState!.validate()) return;

    final username = usernameController.text.trim();
    final password = passwordController.text;

    // 3. ตรวจสอบ Username และ Password ว่าตรงกับที่กำหนดหรือไม่
    if (username == validUsername && password == validPassword) {
      // กรณีข้อมูลถูกต้อง แสดง AlertDialog แจ้งเข้าสู่ระบบสำเร็จ
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('เข้าสู่ระบบสำเร็จ'),
          content: Text('ยินดีต้อนรับ $username'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('ตกลง'),
            ),
          ],
        ),
      );
    } else {
      // กรณีข้อมูลไม่ถูกต้อง แสดง SnackBar แจ้งเตือน
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('ชื่อผู้ใช้หรือรหัสผ่านไม่ถูกต้อง'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // ฟังก์ชันล้างข้อมูลทั้งหมดเมื่อกดปุ่ม Reset
  void resetForm() {
    FocusScope.of(context).unfocus();
    formKey.currentState?.reset(); // ล้างข้อความ Error สีแดงใต้ช่อง
    usernameController.clear(); // ล้างข้อความในช่อง Username
    passwordController.clear(); // ล้างข้อความในช่อง Password
    ScaffoldMessenger.of(context).clearSnackBars(); // ปิด SnackBar ที่ค้างอยู่ (ถ้ามี)
    setState(() {
      hidePassword = true; // คืนค่ากลับเป็นซ่อนรหัสผ่าน
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Example2'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        // ใช้ Form ครอบช่องกรอกทั้งหมดและผูกกับ formKey
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 16),

              // ช่องกรอก Username
              TextFormField(
                controller: usernameController,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'ชื่อผู้ใช้',
                  hintText: 'กรอกชื่อผู้ใช้',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                // ตรวจสอบว่าต้องไม่เป็นค่าว่าง
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'กรุณากรอก ข้อมูล';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // ช่องกรอก Password พร้อมปุ่มเปิด-ปิดการแสดงรหัสผ่าน
              TextFormField(
                controller: passwordController,
                obscureText: hidePassword, // ซ่อนตัวอักษรตามค่า hidePassword
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => login(), // กด Done บนคีย์บอร์ดเพื่อล็อกอินได้ทันที
                decoration: InputDecoration(
                  labelText: 'รหัสผ่าน',
                  hintText: 'กรอกรหัสผ่าน',
                  prefixIcon: const Icon(Icons.lock),
                  border: const OutlineInputBorder(),
                  // ปุ่มไอคอนรูปตาสำหรับสลับซ่อน/แสดงรหัสผ่าน
                  suffixIcon: IconButton(
                    icon: Icon(
                      hidePassword ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () => setState(() {
                      hidePassword = !hidePassword;
                    }),
                  ),
                ),
                // ตรวจสอบว่าต้องไม่เป็นค่าว่าง
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'กรุณากรอก Password';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // ปุ่ม Login
            Center(
              child: SizedBox(
              width: 115, // กำหนดความกว้างของปุ่ม
              height: 60, // กำหนดความสูงของปุ่ม
              child:ElevatedButton(
                onPressed: login,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 0, 192, 0),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: const Text('ล็อกอิน', style: TextStyle(fontSize: 17)),
              ),
            
              )
            ),
            //ระยะห่างแนวตั้ง
             const SizedBox(height: 24),

            Center(
              // ปุ่ม Reset
             child: SizedBox(

              width: 115, // กำหนดความกว้างของปุ่ม
              height: 60, // กำหนดความสูงของปุ่ม

              child:OutlinedButton(
                onPressed: resetForm,
                style: OutlinedButton.styleFrom(

                  backgroundColor: const Color.fromARGB(255, 211, 0, 0),
                  foregroundColor: Colors.white,

                 padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: const Text('รีเซ็ต', style: TextStyle(fontSize: 17)),
              ),
             ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}