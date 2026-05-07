import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'screens/home_screen.dart';
import 'utils/style.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  MobileAds.instance.initialize();
  
  runApp(const QuickOCRApp());
}

class QuickOCRApp extends StatelessWidget {
  const QuickOCRApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QuickOCR',
      theme: ThemeData(
        primarySwatch: Colors.grey,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: QuickOCRStyle.appBarTheme,
        fontFamily: 'AppleSDGothicNeo', // Use Apple's default-like font if available
      ),
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}
