import 'package:flutter/material.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    const Color verdeLima = Color(0xFF32CD32);

    return Scaffold(
      // AppBar transparente para que no rompa el fondo gris oscuro
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: verdeLima), // Flecha en verde
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Crear Cuenta",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const Text(
              "Únete a la comunidad EasyDiet hoy mismo",
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 35),

            // Campos de entrada
            _buildInput("Nombre de Usuario", Icons.person, verdeLima),
            _buildInput("Email", Icons.email, verdeLima),
            _buildInput("Contraseña", Icons.lock, verdeLima, isPass: true),
            _buildInput(
              "Confirmar Contraseña",
              Icons.lock_outline,
              verdeLima,
              isPass: true,
            ),

            const SizedBox(height: 30),

            // Botón Sign Up (Estilo EasyDiet)
            ElevatedButton(
              onPressed: () {
                // Aquí iría el registro en Firebase
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 55),
                backgroundColor: verdeLima,
                foregroundColor:
                    Colors.black, // Texto negro para mejor contraste
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 4,
              ),
              child: const Text(
                "REGISTRARSE",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),

            const SizedBox(height: 25),

            // Enlace de retorno al Login
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "¿Ya tienes una cuenta? ",
                    style: TextStyle(color: Colors.white70),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, '/login'),
                    child: const Text(
                      "Inicia Sesión",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: verdeLima,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget auxiliar mejorado para EasyDiet
  Widget _buildInput(
    String label,
    IconData icon,
    Color accentColor, {
    bool isPass = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: TextField(
        obscureText: isPass,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white60),
          prefixIcon: Icon(icon, color: accentColor),
          // Borde inferior sutil
          enabledBorder: const UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.white24),
          ),
          // Borde resaltado al escribir
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: accentColor, width: 2),
          ),
        ),
      ),
    );
  }
}
