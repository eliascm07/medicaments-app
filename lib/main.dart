import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'config/theme/app_theme.dart';
import 'features/medicaments/presentation/pages/main_navigation_page.dart';
import 'features/medicaments/presentation/providers/medicine_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MedicineProvider()..loadMedicines(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Medicaments App',

        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: ThemeMode.system, // usa modo del sistema

        home: const MainNavigationPage(),
      ),
    );
  }
}
