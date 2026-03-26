import 'package:flutter/material.dart';

class Bienvenidos extends StatelessWidget {
  const Bienvenidos({super.key});

  @override
  Widget build(BuildContext context) {
    // Definimos el color verde lima para usarlo en varios puntos
    const Color verdeLima = Color(0xFF32CD32);

    return Scaffold(
      // El fondo ya será gris oscuro gracias al Theme del main.dart
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // Fila 1: Título con estilo EasyDiet
              const Text(
                "EasyDiet", 
                style: TextStyle(
                  fontSize: 40, 
                  fontWeight: FontWeight.bold, 
                  color: verdeLima, // Color principal del negocio
                  letterSpacing: 2,
                ),
              ),
              
              // Fila 2: Subtítulo en blanco/gris claro
              const Text(
                "Tu camino saludable comienza aquí", 
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, color: Colors.white70),
              ),
              
              // Fila 3: Imagen
              Image.network(
                'https://raw.githubusercontent.com/Eliseo128/Imagenes-para-flutter-6to-I-fecha-11-feb-2026/refs/heads/main/bienvenida.png',
                height: 250,
                // Si la imagen falla en web, mostramos un icono de repuesto
                errorBuilder: (context, error, stackTrace) => 
                  const Icon(Icons.apple, size: 150, color: verdeLima),
              ),
              
              // Fila 4: Botón Login (Verde Lima con texto negro para contraste)
              ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/login'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 55),
                  backgroundColor: verdeLima,
                  foregroundColor: Colors.black, // Texto negro sobre verde resalta mejor
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 5,
                ),
                child: const Text("INICIAR SESIÓN", style: TextStyle(fontWeight: FontWeight.bold)),
              ),
              
              // Fila 5: Botón Sign Up Redondeado
              OutlinedButton(
                onPressed: () => Navigator.pushNamed(context, '/signup'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  side: const BorderSide(color: verdeLima, width: 2),
                  foregroundColor: verdeLima, // Texto en verde
                ),
                child: const Text("CREAR CUENTA", style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}