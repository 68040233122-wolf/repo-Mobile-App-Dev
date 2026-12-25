import 'dart:io';

// ===== ขั้นที่ 1: ที่เก็บข้อมูลนักศึกษา =====
// นักศึกษาแต่ละคนคือ 1 Map เก็บใน List
List<Map<String, dynamic>> students = [];

// ===== ขั้นที่ 2: ฟังก์ชันช่วยรับข้อมูล =====
String readText(String message) {
  stdout.write(message);
  String? input = stdin.readLineSync();
  return input ?? '';
}

int? readInt(String message) {
  stdout.write(message);
  String? input = stdin.readLineSync();
  return int.tryParse(input ?? '');
}

// รับคะแนน 0-100 ถ้าไม่ถูกต้องให้ถามซ้ำ
double readScore(String message) {
  while (true) {
    stdout.write(message);
    String? input = stdin.readLineSync();
    double? score = double.tryParse(input ?? '');
    if (score != null && score >= 0 && score <= 100) {
      return score;
    }
    print('คะแนนต้องเป็นตัวเลขระหว่าง 0-100');
  }
}

// ===== ขั้นที่ 3: คำนวณเกรด =====
String calculateGrade(double total) {
  return switch (total) {
    >= 80 => 'A',
    >= 70 => 'B',
    >= 60 => 'C',
    >= 50 => 'D',
    _ => 'F',
  };
}

// ===== ขั้นที่ 4: ค้นหานักศึกษาจากรหัส (คืน index หรือ -1) =====
int findStudent(String id) {
  for (int i = 0; i < students.length; i++) {
    if (students[i]['studentid'] == id) {
      return i;
    }
  }
  return -1;
}

// ===== ขั้นที่ 5: เพิ่มข้อมูลนักศึกษา =====
void addStudent() {
  print('--- เพิ่มข้อมูลนักศึกษา ---');
  String id = readText('รหัสนักศึกษา : ');
  if (id == '') {
    print('รหัสนักศึกษาห้ามว่าง');
    return;
  }
  if (findStudent(id) != -1) {
    print('รหัสนักศึกษานี้มีอยู่แล้ว');
    return;
  }

  String name = readText('ชื่อ-สกุล : ');
  double score1 = readScore('คะแนนเก็บ (0-100) : ');
  double score2 = readScore('คะแนนสอบ (0-100) : ');

  // คะแนนเก็บ 40% + คะแนนสอบ 60%
  double total = score1 * 0.4 + score2 * 0.6;
  String grade = calculateGrade(total);

  students.add({
    'studentid': id,
    'name': name,
    'score1': score1,
    'score2': score2,
    'total': total,
    'grade': grade,
  });
  print('เพิ่มข้อมูลสำเร็จ!');
}

// ===== ขั้นที่ 6: แสดงข้อมูลนักศึกษา =====
void viewStudents() {
  if (students.length == 0) {
    print('ยังไม่มีข้อมูลนักศึกษา');
    return;
  }

  print('--- แสดงข้อมูลนักศึกษา ---');
  print('รหัส   ชื่อ-สกุล   เก็บ   สอบ   รวม   เกรด');
  for (Map<String, dynamic> s in students) {
    double total = s['total'];
    print('${s['studentid']}   ${s['name']}   ${s['score1']}   '
        '${s['score2']}   ${total.toStringAsFixed(1)}   ${s['grade']}');
  }
}

// ===== ขั้นที่ 7: แก้ไขคะแนน =====
void editScore() {
  String id = readText('แก้ไขคะแนน รหัส : ');
  int index = findStudent(id);
  if (index == -1) {
    print('ไม่พบรหัสนักศึกษานี้');
    return;
  }

  double score1 = readScore('คะแนนเก็บใหม่ : ');
  double score2 = readScore('คะแนนสอบใหม่ : ');
  double total = score1 * 0.4 + score2 * 0.6;

  // อัปเดตค่าใน Map เดิม (รวมคะแนนรวมและเกรดด้วย)
  students[index]['score1'] = score1;
  students[index]['score2'] = score2;
  students[index]['total'] = total;
  students[index]['grade'] = calculateGrade(total);
  print('แก้ไขข้อมูลสำเร็จ!');
}

// ===== ขั้นที่ 8: ลบข้อมูลนักศึกษา =====
void deleteStudent() {
  String id = readText('ลบข้อมูล รหัส : ');
  int index = findStudent(id);
  if (index == -1) {
    print('ไม่พบรหัสนักศึกษานี้');
  } else {
    students.removeAt(index);
    print('ลบข้อมูลเรียบร้อย!');
  }
}

// ===== ขั้นที่ 9: รายงานสรุปผล =====
void showReport() {
  if (students.length == 0) {
    print('ยังไม่มีข้อมูลนักศึกษา');
    return;
  }

  int countA = 0;
  int countB = 0;
  int countC = 0;
  int countD = 0;
  int countF = 0;
  double sum = 0;
  double max = students[0]['total'];
  double min = students[0]['total'];

  for (Map<String, dynamic> s in students) {
    String grade = s['grade'];
    double total = s['total'];

    switch (grade) {
      case 'A':
        countA++;
      case 'B':
        countB++;
      case 'C':
        countC++;
      case 'D':
        countD++;
      default:
        countF++;
    }

    sum += total;
    if (total > max) {
      max = total;
    }
    if (total < min) {
      min = total;
    }
  }

  double average = sum / students.length;

  print('--- รายงานสรุปผล ---');
  print('จำนวนนักศึกษาทั้งหมด : ${students.length} คน');
  print('สรุปผลตามเกรด');
  print('  เกรด A : $countA คน');
  print('  เกรด B : $countB คน');
  print('  เกรด C : $countC คน');
  print('  เกรด D : $countD คน');
  print('  เกรด F : $countF คน');
  print('คะแนนเฉลี่ย : ${average.toStringAsFixed(2)}');
  print('คะแนนสูงสุด : ${max.toStringAsFixed(2)}');
  print('คะแนนต่ำสุด : ${min.toStringAsFixed(2)}');
}

// ===== ขั้นที่ 10: เมนูหลัก (วนซ้ำจนกว่าจะเลือก Exit) =====
void main() {
  bool running = true;

  while (running) {
    print('');
    print('===== Student Score Management =====');
    print('1. เพิ่มข้อมูลนักศึกษา (Add Student)');
    print('2. แสดงข้อมูลนักศึกษา (View Students)');
    print('3. แก้ไขข้อมูลคะแนน (Edit Score)');
    print('4. ลบข้อมูลนักศึกษา (Delete Student)');
    print('5. แสดงรายงานสรุปผล (Report Summary)');
    print('0. ออกจากระบบ (Exit)');

    int? choice = readInt('เลือกเมนู (0-5) : ');

    switch (choice) {
      case 1:
        addStudent();
      case 2:
        viewStudents();
      case 3:
        editScore();
      case 4:
        deleteStudent();
      case 5:
        showReport();
      case 0:
        print('ขอบคุณที่ใช้งานโปรแกรม!');
        running = false;
      default:
        print('เมนูไม่ถูกต้อง กรุณาเลือก 0-5');
    }
  }
}