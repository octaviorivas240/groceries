import 'package:flutter/material.dart';

// Importamos todas las pantallas
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/config_screen.dart';
import 'screens/dulceria_screen.dart';
import 'screens/panaderia_screen.dart';
import 'screens/snack_screen.dart';
import 'screens/dulces_especiales_screen.dart';
import 'screens/bebidas_screen.dart'; // NUEVA
import 'screens/abarrotes_screen.dart'; // NUEVA

void main() {
  runApp(const GroceriesApp());
}

class GroceriesApp extends StatelessWidget {
  const GroceriesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Groceries',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        useMaterial3: true,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
        ),
      ),
      // Ruta inicial
      initialRoute: '/',
      // Rutas nombradas
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/config': (context) => const ConfigScreen(),
        '/dulceria': (context) => const DulceriaScreen(),
        '/panaderia': (context) => const PanaderiaScreen(),
        '/snack': (context) => const SnackScreen(),
        '/dulces': (context) => const DulcesEspecialesScreen(),
        '/bebidas': (context) => const BebidasScreen(), // NUEVA
        '/abarrotes': (context) => const AbarrotesScreen(), // NUEVA
      },
      // Ruta 404
      onUnknownRoute: (settings) {
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            appBar: AppBar(title: const Text('Error')),
            body: const Center(
              child: Text(
                '404 - Página no encontrada',
                style: TextStyle(fontSize: 18, color: Colors.red),
              ),
            ),
          ),
        );
      },
    );
  }
}
