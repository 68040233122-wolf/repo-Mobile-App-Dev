import 'package:material_ui/material_ui.dart';
import 'csat_survey.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Login System',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: const Color.fromARGB(255, 225, 133, 5)),
      ),
     home: const CustomerSatisfactionSurvey(),
    );
  }
}