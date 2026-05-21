import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const LogoBeatTreat(),
              const SizedBox(height: 40),
              const TabsLoginWidget(),
              const SizedBox(height: 36),
              _buildTextField('Email'),
              const SizedBox(height: 16),
              _buildTextField('Password', obscure: true),
              const SizedBox(height: 16),
              const RecuerdameRow(),
              const SizedBox(height: 24),
              _buildBotonLogin(),
              const SizedBox(height: 28),
              const Text(
                'Olvidaste tu contraseña ?',
                style: TextStyle(color: Color(0xFF888888), fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String placeholder, {bool obscure = false}) {
    return TextField(
      obscureText: obscure,
      style: const TextStyle(color: Color(0xFF1A1A1A)),
      decoration: InputDecoration(
        hintText: placeholder,
        hintStyle: const TextStyle(color: Color(0xFF888888)),
        filled: true,
        fillColor: const Color(0xFFEEEEEE),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildBotonLogin() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF9B30D9),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
        ),
        child: const Text(
          'INICIAR SESIÓN',
          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class LogoBeatTreat extends StatelessWidget {
  const LogoBeatTreat({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: const Color(0xFF9B30D9),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Image.asset('assets/images/logo_beattreat.png'),
        ),
        const SizedBox(width: 14),
        const Text(
          'BeatTreat',
          style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

class TabsLoginWidget extends StatelessWidget {
  const TabsLoginWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _TabItem(texto: 'Sign In', seleccionado: true),
        _TabItem(texto: 'Sign Up', seleccionado: false),
      ],
    );
  }
}

class _TabItem extends StatelessWidget {
  final String texto;
  final bool seleccionado;

  const _TabItem({required this.texto, required this.seleccionado});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          texto,
          style: TextStyle(
            color: seleccionado ? Colors.white : const Color(0xFF888888),
            fontSize: 18,
            fontWeight: seleccionado ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          width: 80,
          height: 3,
          decoration: BoxDecoration(
            color: seleccionado ? const Color(0xFF9B30D9) : Colors.transparent,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }
}

class RecuerdameRow extends StatelessWidget {
  const RecuerdameRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Text('Recuerda mi usuario', style: TextStyle(color: Colors.white, fontSize: 14)),
        const SizedBox(width: 8),
        Checkbox(
          value: false,
          onChanged: (_) {},
          activeColor: const Color(0xFF9B30D9),
          side: const BorderSide(color: Colors.white),
        ),
      ],
    );
  }
}