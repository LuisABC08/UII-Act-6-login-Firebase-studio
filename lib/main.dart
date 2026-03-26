import 'package:flutter/material.dart';
import 'mispantallas/bienvenidos.dart';
import 'mispantallas/login.dart';
import 'mispantallas/signup.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'EasyDiet Login',
      theme: ThemeData(
        useMaterial3: true,
        // Configuración de colores para EasyDiet
        scaffoldBackgroundColor: const Color(0xFF212121), // Gris muy oscuro
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF32CD32), // Verde Lima
          brightness: Brightness.dark,
          primary: const Color(0xFF32CD32),   // Botones y resaltados en Verde Lima
          surface: const Color(0xFF424242),   // Cajas de texto y AppBar en Gris claro
        ),
        // Estilo de los textos en blanco por defecto
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.white),
          bodyMedium: TextStyle(color: Colors.white),
        ),
        // Personalización de los campos de texto (Input)
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF424242),
          labelStyle: const TextStyle(color: Colors.white70),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
        ),
      ),
      // Rutas Nombradas originales
      initialRoute: '/',
      routes: {
        '/': (context) => const Bienvenidos(),
        '/login': (context) => const Login(),
        '/signup': (context) => const SignUp(),
      },
    );
  }
}