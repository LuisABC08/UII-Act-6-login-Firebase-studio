import 'package:flutter/material.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    // Color principal del negocio
    const Color verdeLima = Color(0xFF32CD32);

    return Scaffold(
      // El fondo gris oscuro viene del Theme en main.dart
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: verdeLima),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 20.0),
          child: Column(
            children: [
              const Text(
                "Iniciar Sesión", 
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white)
              ),
              const SizedBox(height: 10),
              const Text(
                "Ingresa tus credenciales de EasyDiet", 
                style: TextStyle(color: Colors.white70)
              ),
              const SizedBox(height: 40),

              // Campo de Email
              TextField(
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: "Email",
                  prefixIcon: const Icon(Icons.email, color: verdeLima),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.white24),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: verdeLima),
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Campo de Password
              TextField(
                obscureText: true,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: "Contraseña",
                  prefixIcon: const Icon(Icons.lock, color: verdeLima),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.white24),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: verdeLima),
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
              const SizedBox(height: 40),

              // Botón de Iniciar Sesión (Estilo Stadium Verde Lima)
              ElevatedButton(
                onPressed: () {
                  // Aquí iría la lógica de autenticación
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 55),
                  shape: const StadiumBorder(),
                  backgroundColor: verdeLima,
                  foregroundColor: Colors.black, // Texto negro para contraste
                  elevation: 5,
                ),
                child: const Text("ENTRAR", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
              const SizedBox(height: 25),

              // Texto para ir a Sign Up
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("¿No tienes cuenta? ", style: TextStyle(color: Colors.white)),
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, '/signup'),
                    child: const Text(
                      "Regístrate", 
                      style: TextStyle(fontWeight: FontWeight.bold, color: verdeLima)
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),

              // Imagen decorativa del repo
              Opacity(
                opacity: 0.8,
                child: Image.network(
                  'https://raw.githubusercontent.com/Eliseo128/Imagenes-para-flutter-6to-I-fecha-11-feb-2026/refs/heads/main/fondo.png',
                  height: 120,
                  errorBuilder: (context, error, stackTrace) => 
                    const Icon(Icons.restaurant, size: 80, color: Colors.white10),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}