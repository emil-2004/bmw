import 'package:material_ui/material_ui.dart';

import 'screens/bmw_home_page.dart';
import 'theme/bmw_theme.dart';

void main() {
  runApp(const BmwShowroomApp());
}

class BmwShowroomApp extends StatelessWidget {
  const BmwShowroomApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMW Coupes & M Competition',
      debugShowCheckedModeBanner: false,
      theme: BmwTheme.darkTheme,
      home: const BmwHomePage(),
    );
  }
}
