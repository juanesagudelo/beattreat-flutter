import 'package:beattreat/screens/album_detalle_screen.dart';
import 'package:beattreat/screens/biblioteca_screen.dart';
import 'package:beattreat/screens/descubre_screen.dart';
import 'package:beattreat/screens/home_screen.dart';
import 'package:beattreat/screens/mi_perfil_screen.dart';
import 'package:flutter/material.dart';
import 'package:beattreat/screens/login_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: MiPerfilScreen(),
    );
  }
}