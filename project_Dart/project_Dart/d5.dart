import 'dart:io';

// ===== ขั้นที่ 1: ข้อมูลสินค้าและตะกร้า =====
List<Map<String, dynamic>> products = [
  {'code': 'P01', 'name': 'หูฟังไร้สาย', 'price': 890.0},
  {'code': 'P02', 'name': 'เมาส์ไร้สาย', 'price': 390.0},
  {'code': 'P03', 'name': 'คีย์บอร์ด', 'price': 790.0},
  {'code': 'P04', 'name': 'กระเป๋าโน้ตบุ๊ก', 'price': 1290.0},
  {'code': 'P05', 'name': 'แฟลชไดรฟ์ 64GB', 'price': 350.0},
];

List<Map<String, dynamic>> cart = [];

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

// ===== ขั้นที่ 3: แสดงรายการสินค้า =====
void showProducts() {
  print('----- Product List -----');
  print('Code   Product   Price (Baht)');
  for (Map<String, dynamic> p in products) {
    print('${p['code']}   ${p['name']}   ${p['price']}');
  }
}

// ===== ขั้นที่ 4: เพิ่มสินค้าลงตะกร้า =====
void addToCart() {
  String code = readText('Enter product code: ');

  // ค้นหาสินค้าจากรหัส
  Map<String, dynamic>? found;
  for (Map<String, dynamic> p in products) {
    if (p['code'] == code) {
      found = p;
    }
  }
  if (found == null) {
    print('ไม่พบรหัสสินค้านี้');
    return;
  }

  // ตรวจสอบจำนวน
  int? qty = readInt('Enter quantity: ');
  if (qty == null || qty <= 0) {
    print('จำนวนต้องเป็นตัวเลขที่มากกว่า 0');
    return;
  }

  // ถ้ามีสินค้านี้ในตะกร้าอยู่แล้ว ให้บวกจำนวนเพิ่ม
  for (Map<String, dynamic> item in cart) {
    if (item['code'] == code) {
      item['quantity'] = item['quantity'] + qty;
      print('เพิ่มสินค้าในตะกร้าเรียบร้อย!');
      return;
    }
  }

  // ถ้ายังไม่มี ให้เพิ่มรายการใหม่
  cart.add({
    'code': code,
    'name': found['name'],
    'price': found['price'],
    'quantity': qty,
  });
  print('เพิ่มสินค้าในตะกร้าเรียบร้อย!');
}

// ===== ขั้นที่ 5: คำนวณราคา =====
double getSubtotal() {
  double sum = 0;
  for (Map<String, dynamic> item in cart) {
    double price = item['price'];
    int quantity = item['quantity'];
    sum += price * quantity;
  }
  return sum;
}

double getDiscount(double subtotal) {
  return subtotal >= 1000 ? subtotal * 0.10 : 0;
}

double calculateTotal() {
  double subtotal = getSubtotal();
  return subtotal - getDiscount(subtotal);
}

// ===== ขั้นที่ 6: แสดงตะกร้า =====
void viewCart() {
  if (cart.length == 0) {
    print('ตะกร้าว่างเปล่า');
    return;
  }

  print('----- Your Cart -----');
  print('Code   Product   Price   Qty   Total');
  for (Map<String, dynamic> item in cart) {
    double lineTotal = item['price'] * item['quantity'];
    print('${item['code']}   ${item['name']}   ${item['price']}   '
        '${item['quantity']}   $lineTotal');
  }

  double subtotal = getSubtotal();
  double discount = getDiscount(subtotal);
  print('-------------------------------');
  print('ราคารวม (Subtotal) : ${subtotal.toStringAsFixed(2)} บาท');
  print('ส่วนลด 10%         : ${discount.toStringAsFixed(2)} บาท');
  print('ยอดสุทธิ (Total)   : ${calculateTotal().toStringAsFixed(2)} บาท');
}

// ===== ขั้นที่ 7: ลบสินค้าออกจากตะกร้า =====
void removeFromCart() {
  String code = readText('Enter product code to remove: ');

  int index = -1;
  for (int i = 0; i < cart.length; i++) {
    if (cart[i]['code'] == code) {
      index = i;
      break;
    }
  }

  if (index == -1) {
    print('ไม่พบสินค้านี้ในตะกร้า');
  } else {
    cart.removeAt(index);
    print('ลบสินค้าออกจากตะกร้าเรียบร้อย!');
  }
}

// ===== ขั้นที่ 8: ชำระเงิน =====
void checkout() {
  if (cart.length == 0) {
    print('ตะกร้าว่างเปล่า ไม่สามารถชำระเงินได้');
    return;
  }

  print('----- Checkout -----');
  double subtotal = getSubtotal();
  double discount = getDiscount(subtotal);
  print('ราคารวม (Subtotal) : ${subtotal.toStringAsFixed(2)} บาท');
  print('ส่วนลด 10%         : ${discount.toStringAsFixed(2)} บาท');
  print('ยอดสุทธิ (Total)   : ${calculateTotal().toStringAsFixed(2)} บาท');

  String answer = readText('ยืนยันการชำระเงิน (Y/N): ');
  if (answer == 'Y' || answer == 'y') {
    cart.clear();
    print('ชำระเงินเรียบร้อย!');
    print('ขอบคุณที่ใช้บริการค่ะ');
  } else {
    print('ยกเลิกการชำระเงิน');
  }
}

// ===== ขั้นที่ 9: เมนูหลัก (วนซ้ำจนกว่าจะเลือก Exit) =====
void main() {
  bool running = true;

  while (running) {
    print('');
    print('===== Shopping Cart System =====');
    print('1. View Products');
    print('2. Add to Cart');
    print('3. View Cart');
    print('4. Remove from Cart');
    print('5. Checkout');
    print('0. Exit');

    int? choice = readInt('Select menu: ');

    switch (choice) {
      case 1:
        showProducts();
      case 2:
        addToCart();
      case 3:
        viewCart();
      case 4:
        removeFromCart();
      case 5:
        checkout();
      case 0:
        print('Thank you for using Shopping Cart System.');
        print('Good bye!');
        running = false;
      default:
        print('เมนูไม่ถูกต้อง กรุณาเลือก 0-5');
    }
  }
}