// นำเข้าไลบรารี Material UI สำหรับใช้งาน Widget และองค์ประกอบหน้าจอต่างๆ
import 'package:material_ui/material_ui.dart';

// สร้างคลาส CustomerSatisfactionSurvey แบบ StatefulWidget เพราะมีการเก็บและอัปเดตสถานะของแบบประเมิน
class CustomerSatisfactionSurvey extends StatefulWidget {
  const CustomerSatisfactionSurvey({super.key});

  @override
  State<CustomerSatisfactionSurvey> createState() =>
      _CustomerSatisfactionSurveyState();
}

class _CustomerSatisfactionSurveyState
    extends State<CustomerSatisfactionSurvey> {
  // กุญแจเชื่อมต่อ Form สำหรับสั่งตรวจสอบข้อมูล (validate) และล้างสถานะ Error (reset)
  final formKey = GlobalKey<FormState>();

  // Controller สำหรับอ่านและล้างข้อความในช่องกรอก
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final commentController = TextEditingController();

  // รายการบริการสำหรับแสดงใน DropdownButtonFormField
  static const List<String> services = [
    'ฝ่ายขาย',
    'ฝ่ายบริการลูกค้า',
    'ระบบออนไลน์ / แอปพลิเคชัน',
    'การจัดส่งสินค้า',
  ];

  // ค่าที่เลือกใน Dropdown (เริ่มเป็น null เพื่อบังคับให้ผู้ใช้เลือก)
  String? selectedService;

  // วันที่ใช้บริการ (เลือกจาก DatePicker, ไม่บังคับ)
  DateTime? selectedDate;

  // คะแนนความพึงพอใจจาก Slider (1 ถึง 5 คะแนน)
  double score = 3;

  // ระดับความพึงพอใจโดยรวมสำหรับ RadioGroup + RadioListTile
  String overallLevel = 'good';

  // สิ่งที่ประทับใจ (เลือกได้หลายข้อด้วย Map และ CheckboxListTile)
  final Map<String, bool> highlights = {
    'ความรวดเร็วในการให้บริการ': false,
    'ความสุภาพและการเอาใจใส่ของพนักงาน': false,
    'คุณภาพสินค้าและบริการ': false,
    'ความสะดวกในการติดต่อใช้งาน': false,
  };

  // สถานะความยินดีแนะนำบริการให้ผู้อื่น (SwitchListTile)
  bool wouldRecommend = false;

  // คืนทรัพยากรของ Controller เมื่อปิดหน้าจอเพื่อป้องกัน Memory Leak
  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    commentController.dispose();
    super.dispose();
  }

  // แปลงรหัสระดับความพึงพอใจเป็นข้อความภาษาไทย
  String getLevelLabel(String value) {
    switch (value) {
      case 'very_good':
        return 'ดีมาก';
      case 'good':
        return 'ดี';
      case 'fair':
        return 'ปานกลาง';
      case 'poor':
        return 'ควรปรับปรุง';
      default:
        return value;
    }
  }

  // แปลงคะแนนตัวเลขเป็นคำบรรยายประกอบ Slider
  String getScoreLabel(double value) {
    switch (value.round()) {
      case 1:
        return '1 / 5 (ไม่พอใจมาก)';
      case 2:
        return '2 / 5 (ไม่พอใจ)';
      case 3:
        return '3 / 5 (ปานกลาง)';
      case 4:
        return '4 / 5 (พอใจ)';
      case 5:
        return '5 / 5 (พอใจมาก)';
      default:
        return '${value.round()} / 5';
    }
  }

  // แปลง DateTime เป็นข้อความรูปแบบ วัน/เดือน/ปี
  String formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year + 543; // แสดงเป็น พ.ศ.
    return '$day/$month/$year';
  }

  // เปิดหน้าต่างเลือกวันที่ใช้บริการ
  Future<void> pickServiceDate() async {
    FocusScope.of(context).unfocus();
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: now,
    );

    if (picked == null || !mounted) return;
    setState(() => selectedDate = picked);
  }

  // ฟังก์ชันตรวจสอบและส่งแบบประเมิน
  void submitSurvey() {
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).clearSnackBars();

    // ตรวจสอบเงื่อนไขของทุกช่องใน Form พร้อมกัน
    if (!formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('กรุณากรอกข้อมูลที่จำเป็นให้ครบถ้วนและถูกต้อง'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final comment = commentController.text.trim();
    final selectedHighlights = highlights.entries
        .where((e) => e.value)
        .map((e) => e.key)
        .toList();

    // แสดง AlertDialog สรุปผลการประเมิน
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('สรุปผลการประเมิน'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('ผู้ประเมิน: $name'),
              if (email.isNotEmpty) Text('อีเมล: $email'),
              Text('บริการที่ใช้: ${selectedService ?? "-"}'),
              Text(
                'วันที่ใช้บริการ: ${selectedDate != null ? formatDate(selectedDate!) : "ไม่ได้ระบุ"}',
              ),
              const Divider(height: 20),
              Text('คะแนนความพึงพอใจ: ${getScoreLabel(score)}'),
              Text('ระดับโดยรวม: ${getLevelLabel(overallLevel)}'),
              Text(
                'สิ่งที่ประทับใจ: ${selectedHighlights.isEmpty ? "ไม่ได้เลือก" : selectedHighlights.join(", ")}',
              ),
              Text(
                'แนะนำให้ผู้อื่น: ${wouldRecommend ? "ยินดีแนะนำ" : "ยังไม่แน่ใจ"}',
              ),
              if (comment.isNotEmpty) ...[
                const Divider(height: 20),
                Text('ข้อเสนอแนะเพิ่มเติม: $comment'),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('ขอบคุณสำหรับการร่วมประเมินความพึงพอใจ'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('ตกลง'),
          ),
        ],
      ),
    );
  }

  // ฟังก์ชันล้างข้อมูลทั้งหมดในแบบประเมิน
  void resetForm() {
    FocusScope.of(context).unfocus();
    formKey.currentState?.reset(); // ล้างข้อความ Error และคืนค่า Dropdown เป็น initialValue (null)
    nameController.clear();
    emailController.clear();
    commentController.clear();
    ScaffoldMessenger.of(context).clearSnackBars();

    setState(() {
      selectedService = null;
      selectedDate = null;
      score = 3;
      overallLevel = 'good';
      for (final key in highlights.keys) {
        highlights[key] = false;
      }
      wouldRecommend = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Customer Satisfaction Survey'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // --- ส่วนที่ 1: ข้อมูลผู้ประเมิน ---
              const Text(
                '1. ข้อมูลผู้ประเมิน',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              // ช่องกรอกชื่อ (บังคับกรอก)
              TextFormField(
                controller: nameController,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'ชื่อ-นามสกุล *',
                  hintText: 'กรอกชื่อผู้ประเมิน',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'กรุณากรอกชื่อผู้ประเมิน';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // ช่องกรอกอีเมล (ไม่บังคับ แต่ถ้ากรอกต้องถูกรูปแบบ)
              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'อีเมล (ไม่บังคับ)',
                  hintText: 'example@email.com',
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final text = value?.trim() ?? '';
                  if (text.isEmpty) return null;
                  final emailRegex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w{2,}$');
                  if (!emailRegex.hasMatch(text)) {
                    return 'รูปแบบอีเมลไม่ถูกต้อง';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // เลือกประเภทบริการด้วย DropdownButtonFormField (ใช้ initialValue แทน value)
              DropdownButtonFormField<String>(
                initialValue: null,
                decoration: const InputDecoration(
                  labelText: 'ประเภทบริการที่ใช้ *',
                  prefixIcon: Icon(Icons.category),
                  border: OutlineInputBorder(),
                ),
                hint: const Text('เลือกบริการที่ต้องการประเมิน'),
                items: services
                    .map(
                      (service) => DropdownMenuItem<String>(
                        value: service,
                        child: Text(service),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() => selectedService = value);
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณาเลือกประเภทบริการ';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),

              // เลือกวันที่ใช้บริการด้วย DatePicker
              OutlinedButton.icon(
                onPressed: pickServiceDate,
                icon: const Icon(Icons.calendar_today),
                label: Text(
                  selectedDate != null
                      ? 'วันที่ใช้บริการ: ${formatDate(selectedDate!)}'
                      : 'เลือกวันที่ใช้บริการ (ไม่บังคับ)',
                ),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  alignment: Alignment.centerLeft,
                ),
              ),

              const Divider(height: 32),

              // --- ส่วนที่ 2: คะแนนความพึงพอใจ (Slider) ---
              const Text(
                '2. คะแนนความพึงพอใจ',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                'คะแนนที่เลือก: ${getScoreLabel(score)}',
                style: TextStyle(
                  fontSize: 15,
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Slider(
                value: score,
                min: 1,
                max: 5,
                divisions: 4,
                label: '${score.round()}',
                onChanged: (value) {
                  setState(() => score = value);
                },
              ),

              const Divider(height: 32),

              // --- ส่วนที่ 3: ระดับความพึงพอใจโดยรวม (RadioGroup + RadioListTile) ---
              const Text(
                '3. ระดับความพึงพอใจโดยรวม',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              RadioGroup<String>(
                groupValue: overallLevel,
                onChanged: (value) {
                  if (value != null) {
                    setState(() => overallLevel = value);
                  }
                },
                child: const Column(
                  children: [
                    RadioListTile<String>(
                      value: 'very_good',
                      title: Text('ดีมาก'),
                    ),
                    RadioListTile<String>(
                      value: 'good',
                      title: Text('ดี'),
                    ),
                    RadioListTile<String>(
                      value: 'fair',
                      title: Text('ปานกลาง'),
                    ),
                    RadioListTile<String>(
                      value: 'poor',
                      title: Text('ควรปรับปรุง'),
                    ),
                  ],
                ),
              ),

              const Divider(height: 32),

              // --- ส่วนที่ 4: สิ่งที่ประทับใจ (CheckboxListTile หลายรายการ) ---
              const Text(
                '4. สิ่งที่ท่านประทับใจ (เลือกได้หลายข้อ)',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              ...highlights.keys.map(
                (label) => CheckboxListTile(
                  title: Text(label),
                  value: highlights[label]!,
                  onChanged: (value) {
                    setState(() => highlights[label] = value ?? false);
                  },
                ),
              ),

              const Divider(height: 32),

              // --- ส่วนที่ 5: ความยินดีแนะนำต่อและข้อเสนอแนะ ---
              SwitchListTile(
                title: const Text('ยินดีแนะนำบริการนี้ให้ผู้อื่น'),
                subtitle: Text(
                  wouldRecommend ? 'ใช่ ฉันยินดีแนะนำต่อ' : 'ยังไม่แน่ใจ',
                ),
                value: wouldRecommend,
                activeThumbColor: Colors.green,
                onChanged: (value) {
                  setState(() => wouldRecommend = value);
                },
              ),
              const SizedBox(height: 12),

              // ช่องข้อเสนอแนะเพิ่มเติม (หลายบรรทัด)
              TextFormField(
                controller: commentController,
                maxLines: 3,
                maxLength: 200,
                decoration: const InputDecoration(
                  labelText: 'ข้อเสนอแนะเพิ่มเติม (ไม่บังคับ)',
                  hintText: 'ระบุสิ่งที่ต้องการให้ปรับปรุงหรือชื่นชมเพิ่มเติม',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 24),

              // ปุ่มส่งแบบประเมิน
              ElevatedButton(
                onPressed: submitSurvey,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  'ส่งแบบประเมิน',
                  style: TextStyle(fontSize: 16),
                ),
              ),
              const SizedBox(height: 12),

              // ปุ่มล้างข้อมูลทั้งหมด
              OutlinedButton(
                onPressed: resetForm,
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  'ล้างข้อมูล',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}