import 'dart:io';

// ตัวแปรส่วนกลางสำหรับเก็บข้อมูลบัญชี
const String correctPIN = '1234';
double balance = 10000.00;
double totalWithdrawn = 0.0; // สะสมยอดถอนรวมต่อการเข้าใช้งาน 1 ครั้ง
List<String> history = [];

// 1. ฟังก์ชันตรวจสอบรหัส PIN
bool checkPIN(String pin) {
  return pin == correctPIN;
}


// 2. ฟังก์ชันฝากเงิน (ต้องมากกว่า 0)
void deposit(double amount) {
  if (amount <= 0) {
    print('เกิดข้อผิดพลาด: จำนวนเงินที่ฝากต้องมีค่ามากกว่า 0');
    
  }

  balance += amount;
  history.add(
    'ฝากเงิน: +${amount.toStringAsFixed(2)} บาท (ยอดคงเหลือ: ${balance.toStringAsFixed(2)} บาท)',
  );
  print('ฝากเงิน: ${amount.toStringAsFixed(2)} บาท สำเร็จ!');
  print('ยอดเงินคงเหลือ: ${balance.toStringAsFixed(2)} บาท');
}

// 3. ฟังก์ชันถอนเงิน (> 0, หาร 100 ลงตัว, ถอนรวมไม่เกิน 20,000/ครั้งที่เข้าใช้งาน, ไม่เกินยอดคงเหลือ)
void withdraw(double amount) {
  if (amount <= 0) {
    print('เกิดข้อผิดพลาด: จำนวนเงินที่ถอนต้องมีค่ามากกว่า 0');
  } else if (amount % 100 != 0) {
    print('เกิดข้อผิดพลาด: จำนวนเงินที่ถอนต้องหารด้วย 100 ลงตัว');
  } else if (totalWithdrawn + amount > 20000) {
    double remainingLimit = 20000 - totalWithdrawn;
    print(
      'เกิดข้อผิดพลาด: ถอนเงินรวมเกินวงเงิน 20,000.00 บาทต่อการเข้าใช้งาน 1 ครั้ง (วงเงินคงเหลือ: ${remainingLimit.toStringAsFixed(2)} บาท)',
    );
  } else if (amount > balance) {
    print('เกิดข้อผิดพลาด: ยอดเงินในบัญชีไม่เพียงพอ');
  } else {
    balance -= amount;
    totalWithdrawn += amount;
    history.add(
      'ถอนเงิน: -${amount.toStringAsFixed(2)} บาท (ยอดคงเหลือ: ${balance.toStringAsFixed(2)} บาท)',
    );
    print('ถอนเงิน: ${amount.toStringAsFixed(2)} บาท สำเร็จ!');
    print('ยอดเงินคงเหลือ: ${balance.toStringAsFixed(2)} บาท');
  }
}

// 4. ฟังก์ชันโอนเงิน (ค่าธรรมเนียม 10 บาท, > 0, ไม่เกินยอดคงเหลือรวมค่าธรรมเนียม)
void transfer(String account, double amount) {
  const double fee = 10.0;

  if (account.length != 10 || int.tryParse(account) == null) {
    print('ข้อผิดพลาด: หมายเลขบัญชีปลายทางต้องมีจำนวน 10 หลัก');
    //return;
  }

  if (amount <= 0) {
    print('เกิดข้อผิดพลาด: จำนวนเงินที่โอนต้องมีค่ามากกว่า 0');
    return;
  }

  if (amount + fee > balance) {
    print('เกิดข้อผิดพลาด: ยอดเงินในบัญชีไม่เพียงพอ (รวมค่าธรรมเนียม 10.00 บาท)');
    return;
  }

  balance -= (amount + fee);
  history.add(
    'โอนเงินไปยังบัญชี $account: -${amount.toStringAsFixed(2)} บาท + ค่าธรรมเนียม ${fee.toStringAsFixed(2)} บาท (ยอดคงเหลือ: ${balance.toStringAsFixed(2)} บาท)',
  );
  print(
    'โอนเงิน: ${amount.toStringAsFixed(2)} บาท ไปยังบัญชี $account สำเร็จ! (ค่าธรรมเนียม: ${fee.toStringAsFixed(2)} บาท)',
  );
  print('ยอดเงินคงเหลือ: ${balance.toStringAsFixed(2)} บาท');
}

// 5. ฟังก์ชันแสดงประวัติการทำรายการ
void showHistory() {
  print('===== ประวัติการทำรายการ =====');
  if (history.isEmpty) {
    print('ยังไม่มีประวัติการทำรายการ');
  } else {
    for (int i = 0; i < history.length; i++) {
      print('${i + 1}. ${history[i]}');
    }
  }
}

void main() {
  print('===== ระบบตู้ ATM =====');

  // ตรวจสอบรหัส PIN (ผิดครบ 3 ครั้งให้ยุติการทำงาน)
  int attempts = 0;
  bool isLoggedIn = false;

  while (attempts < 3) {
    stdout.write('กรุณากรอกรหัส PIN: ');
    String inputPin = (stdin.readLineSync() ?? '').trim();

    if (checkPIN(inputPin)) {
      isLoggedIn = true;
      print('เข้าสู่ระบบสำเร็จ!');
      break;
    } else {
      attempts += 1;

      int remaining = 3 - attempts;
      if (remaining > 0) {
        print('รหัส PIN ไม่ถูกต้อง (เหลือโอกาสอีก $remaining ครั้ง)');
      }
    }
  }

  if (!isLoggedIn) {
    print('บัตรถูกระงับการใช้งาน! เนื่องจากป้อนรหัส PIN ไม่ถูกต้องหลายครั้งเกินกำหนด');
    return;
  }

  // แสดงเมนูซ้ำจนกว่าผู้ใช้จะเลือก 0 (Exit)
  int choice = -1;
  do {
    print('');
    print('===== เมนูหลัก =====');
    print('1. ตรวจสอบยอดเงิน');
    print('2. ฝากเงิน');
    print('3. ถอนเงิน');
    print('4. โอนเงิน');
    print('5. ดูประวัติการทำรายการ');
    print('0. ออกจากระบบ');
    stdout.write('เลือกเมนู: ');

    String? inputMenu = stdin.readLineSync();
    choice = int.tryParse(inputMenu ?? '') ?? -1;

    switch (choice) {
      case 1:
        print('ยอดเงินคงเหลือปัจจุบัน: ${balance.toStringAsFixed(2)} บาท');
        break;

      case 2:
        stdout.write('กรุณากรอกจำนวนเงินที่ต้องการฝาก: ');
        double? amount = double.tryParse(stdin.readLineSync() ?? '');
        if (amount == null) {
          print('เกิดข้อผิดพลาด: กรุณาป้อนตัวเลขที่ถูกต้อง');
        } else {
          deposit(amount);
        }
        break;

      case 3:
        stdout.write('กรุณากรอกจำนวนเงินที่ต้องการถอน: ');
        double? amount = double.tryParse(stdin.readLineSync() ?? '');
        if (amount == null) {
          print('เกิดข้อผิดพลาด: กรุณาป้อนตัวเลขที่ถูกต้อง');
        } else {
          withdraw(amount);
        }
        break;

      case 4:
        stdout.write('กรุณากรอกเลขบัญชีปลายทาง (10 หลัก): ');
        String account = (stdin.readLineSync() ?? '').trim();
        stdout.write('กรุณากรอกจำนวนเงินที่ต้องการโอน: ');
        double? amount = double.tryParse(stdin.readLineSync() ?? '');
        if (amount == null) {
          print('เกิดข้อผิดพลาด: กรุณาป้อนตัวเลขที่ถูกต้อง!!');
        } else {
          transfer(account, amount);
        }
        break;

      case 5:
        showHistory();
        break;

      case 0:
        print('ขอบคุณที่ใช้บริการ แล้วพบกันใหม่!');
        break;

      default:
        print('เกิดข้อผิดพลาด: เลือกเมนูไม่ถูกต้อง กรุณาเลือกหมายเลข 0-5');
    }
  } while (choice != 0);
}