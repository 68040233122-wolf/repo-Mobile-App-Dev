import 'dart:io';

// ฟังก์ชันคำนวณเกรดตามเกณฑ์ที่โจทย์กำหนด
String calculateGrade(int score) {
  if (score >= 80) {
    return 'A';
  } else if (score >= 75) {
    return 'B+';
  } else if (score >= 70) {
    return 'B';
  } else if (score >= 65) {
    return 'C+';
  } else if (score >= 60) {
    return 'C';
  } else if (score >= 55) {
    return 'D+';
  } else if (score >= 50) {
    return 'D';
  } else {
    return 'F';
  }
}

void main() {
  print('===== Student Grade Calculator =====');

  // 1. รับจำนวนนักศึกษา (ต้องมากกว่า 0)
  int? numStudents;
  do {
    stdout.write('Enter number of students: ');
    String? inputNum = stdin.readLineSync();
    numStudents = int.tryParse(inputNum ?? '');

    if (numStudents == null || numStudents <= 0) {
      print('Error: Please enter a number greater than 0.');
    }
  } while (numStudents == null || numStudents <= 0);

  // 2. รับคะแนนของนักศึกษาแต่ละคน (0-100) เก็บลงใน List
  List<int> scores = [];
  for (int i = 1; i <= numStudents; i++) {
    int? score;
    do {
      stdout.write('Student $i score: ');
      String? inputScore = stdin.readLineSync();
      score = int.tryParse(inputScore ?? '');

      if (score == null || score < 0 || score > 100) {
        print('Error: Please enter a score between 0 and 100.');
      }
    } while (score == null || score < 0 || score > 100);

    scores.add(score);
  }

  // 3. แสดงรายงานคะแนนและเกรดของนักศึกษาแต่ละคน
  print('');
  print('===== Grade Report =====');
  for (int i = 0; i < scores.length; i++) {
    int currentScore = scores[i];
    String grade = calculateGrade(currentScore);
    print('Student ${i + 1}: $currentScore : $grade');
  }

  // 4. คำนวณค่าสถิติพื้นฐาน (ผลรวม, สูงสุด, ต่ำสุด, สอบผ่าน, สอบไม่ผ่าน)
  int totalScore = 0;
  int highestScore = scores[0];
  int lowestScore = scores[0];
  int passedCount = 0;
  int failedCount = 0;

  for (int score in scores) {
    totalScore += score;

    if (score > highestScore) {
      highestScore = score;
    }
    if (score < lowestScore) {
      lowestScore = score;
    }

    if (score >= 50) {
      passedCount++;
    } else {
      failedCount++;
    }
  }

  double averageScore = totalScore / scores.length;
  double passRate = (passedCount / scores.length) * 100;

  // 5. แสดงสรุปผลการเรียน (Summary)
  print('');
  print('===== Summary =====');
  print('Average score : ${averageScore.toStringAsFixed(2)}');
  print('Highest score : $highestScore');
  print('Lowest score  : $lowestScore');
  print('Passed        : $passedCount ${passedCount == 1 ? 'student' : 'students'}');
  print('Failed        : $failedCount ${failedCount == 1 ? 'student' : 'students'}');
  print('Pass rate     : ${passRate.toStringAsFixed(2)}%');
}