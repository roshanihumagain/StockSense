
import 'package:material_ui/material_ui.dart';
import 'pages/splash_page.dart';

class StockSenseApp extends StatelessWidget {
  const StockSenseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'StockSense',
      home: const SplashScreen(),
    );
  }
}
