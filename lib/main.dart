import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/user_provider.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/qr_scanner_screen.dart';
import 'screens/viaje_screen.dart';
import 'screens/alertas_screen.dart';

void main() {
  runApp(const CitrusTrackApp());
}

class CitrusTrackApp extends StatelessWidget {
  const CitrusTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()..init()),
      ],
      child: MaterialApp(
        title: 'CitrusTrack Mobile',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.orange,
            brightness: Brightness.light,
          ),
          useMaterial3: true,
          appBarTheme: AppBarTheme(
            centerTitle: true,
            elevation: 2,
            backgroundColor: Colors.orange.shade700,
            foregroundColor: Colors.white,
          ),
        ),
        initialRoute: '/login',
        routes: {
          '/login': (context) => const LoginScreen(),
          '/home': (context) => const HomeScreen(),
          '/qr-scanner': (context) => const QrScannerScreen(),
          '/viaje': (context) => const ViajeScreen(),
          '/alertas': (context) => const AlertasScreen(),
        },
      ),
    );
  }
}
