
import 'dart:io';

void main(){

  print('===== Payroll System =====');

// รับข้อมูลจาก แป้นพิมพ์
  stdout.write('Enter Employee name: ');
  String? Emp = stdin.readLineSync();
  String Emps = Emp ??'';

  stdout.write('Base Salary: ');
  String? base = stdin.readLineSync();
  double? bases = double.tryParse(base ??'');

  stdout.write('OT hours : ');
  String? Ot = stdin.readLineSync();
  int? Ots = int.tryParse(Ot ??'');

  stdout.write('Performance grade : ');
  String? grade = stdin.readLineSync();
  String? grades = grade ??'';



// การคำนวณทางคณิตศาสตร์
//คำนวณ โดยการ กำหนด ฟังก์ชั่น
  double calculateOt(int hours){
    return hours*150;
  }
  double calculateBonus(double salary,String grade){
    if(grade=='A'){
      return salary*0.15;
    }else if(grade=='B'){
      return salary*0.1;
    }else if(grade=='C'){
      return salary*0.05;
    }else{
      return 0;
    }
  }
  double calculateSocialSecurity(double salary){
    double sst = salary*0.05;
    if(sst<750){
      return sst;
    }
    else{
      return 750;
    }
  }
  double calculateTax(double totalIncome){
    if(totalIncome>=30000){
      return totalIncome*0.03;
    }
    else{
      return 0;
    }
  }
//คำนวณ เพื่อ หาค่าผลรวม(total)
double total = (bases ?? 0)
    + calculateOt(Ots ?? 0)
    + calculateBonus(bases ?? 0, grades);

    double outcome = calculateSocialSecurity(bases ?? 0)+calculateTax(total ?? 0);
// แสดง ผลลัพธ์ โดยการ เรียกใช้ พารามิเตอร์
   print('\n===== Salary Slip =====');

print('Employee Name  : $Emps');
print('Base Salary    : ${bases ?? 0}');

print('OT Payment     : ${calculateOt(Ots ?? 0)}');

print('Bonus          : ${calculateBonus(bases ?? 0, grades)}');

print('Social Security: ${calculateSocialSecurity(bases ?? 0)}');

print('Tax            : ${calculateTax(total ?? 0)}');

print('------------------------------------------------');
double Netsalary=total-outcome;
print('Net salary    : ${Netsalary} Baht');




















}
