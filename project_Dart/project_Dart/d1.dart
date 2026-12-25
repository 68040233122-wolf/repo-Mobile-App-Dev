import 'dart:io';

void main() {
  print('===== Shipping Calculator =====');

  // 1. รับค่าน้ำหนักสินค้า และวนลูปตรวจสอบให้มากกว่า 0 
  double? weight;
  do {
    stdout.write('Enter weight (kg): ');
    String? inputWeight = stdin.readLineSync();
    weight = double.tryParse(inputWeight ?? '');

    if (weight == null || weight <= 0) {
      print('Error: Invalid weight. Please enter a number greater than 0.');
    }
  } while (weight == null || weight <= 0);

  // 2. รับค่าประเภทการจัดส่ง และวนลูปตรวจสอบให้เป็น 1 หรือ 2
  int? shippingType;
  do {
    stdout.write('Shipping type (1.Normal / 2.Express): ');
    String? inputType = stdin.readLineSync();
    shippingType = int.tryParse(inputType ?? '');

    if (shippingType != 1 && shippingType != 2) {
      print('Error: Invalid shipping type. Please enter 1 or 2.');
    }
  } while (shippingType != 1 && shippingType != 2);

  // 3. รับค่าพื้นที่ปลายทาง และวนลูปตรวจสอบให้เป็น 1 หรือ 2
  int? destination;
  do {
    stdout.write('Destination (1.Local / 2.Other): ');
    String? inputDest = stdin.readLineSync();
    destination = int.tryParse(inputDest ?? '');

    if (destination != 1 && destination != 2) {
      print('Error: Invalid destination. Please enter 1 or 2.');
    }
  } while (destination != 1 && destination != 2);

  // 4. คำนวณค่าจัดส่งพื้นฐานตามน้ำหนัก (if - else if - else)
  double baseFee = 0.0;
  if (weight <= 1) {
    baseFee = 30.0;
  } else if (weight <= 3) {
    baseFee = 50.0;
  } else if (weight <= 5) {
    baseFee = 80.0;
  } else {
    baseFee = 120.0;
  }

  // 5. คำนวณค่าบริการจัดส่งด่วน (เพิ่ม 50% ของค่าจัดส่งพื้นฐาน)
  double expressFee = 0.0;
  if (shippingType == 2) {
    expressFee = baseFee * 0.5;
  } else {
    expressFee = 0.0;
  }

  // 6. คำนวณค่าจัดส่งต่างจังหวัด (คิดเพิ่ม 25 บาท)
  double destinationFee = 0.0;
  if (destination == 2) {
    destinationFee = 25.0;
  } else {
    destinationFee = 0.0;
  }

  // 7. คำนวณยอดรวมค่าจัดส่งทั้งหมด
  double totalShipping = baseFee + expressFee + destinationFee;

  // 8. แสดงผลลัพธ์ตามรูปแบบตัวอย่าง (String Interpolation)
  print('');
  print('Base shipping fee : ${baseFee.toStringAsFixed(2)} Baht');
  print('Express fee       : ${expressFee.toStringAsFixed(2)} Baht');
  print('Destination fee   : ${destinationFee.toStringAsFixed(2)} Baht');
  print('---------------------------------');
  print('Total shipping    : ${totalShipping.toStringAsFixed(2)} Baht');
}