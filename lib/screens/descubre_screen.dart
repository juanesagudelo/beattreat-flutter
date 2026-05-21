import 'package:flutter/material.dart';

class CategoriaUI {
  final String nombre;
  final int colorFondo;
  const CategoriaUI({required this.nombre, required this.colorFondo});
}

class GeneroUI {
  final String nombre;
  final int colorFondo;
  const GeneroUI({required this.nombre, required this.colorFondo});
}

final List<CategoriaUI> categorias = [
  CategoriaUI(nombre: 'Nuevos lanzamientos', colorFondo: 0xFF6366F1),
  CategoriaUI(nombre: 'Géneros y Estadísticas', colorFondo: 0xFF8B5CF6),
  CategoriaUI(nombre: 'Rankings', colorFondo: 0xFF10B981),
  CategoriaUI(nombre: 'Podcasts', colorFondo: 0xFFEC4899),
];

final List<GeneroUI> generos = [
  GeneroUI(nombre: 'Reggaetón', colorFondo: 0xFF6366F1),
  GeneroUI(nombre: 'Popular Colombiana', colorFondo: 0xFFEC4899),
  GeneroUI(nombre: 'Corridos Mexicanos', colorFondo: 0xFFDC2626),
  GeneroUI(nombre: 'Vallenato', colorFondo: 0xFF06B6D4),
  GeneroUI(nombre: 'Trap Latino', colorFondo: 0xFFF97316),
  GeneroUI(nombre: 'Urbano', colorFondo: 0xFFEF4444),
  GeneroUI(nombre: 'Cumbia', colorFondo: 0xFF9333EA),
  GeneroUI(nombre: 'Latin Pop', colorFondo: 0xFF14B8A6),
];

final List<Map<String, dynamic>> nuevosLanzamientos = [
  {'titulo': 'Un Verano Sin Ti', 'artista': 'Bad Bunny', 'rating': 4.7},
  {'titulo': 'Génesis', 'artista': 'Peso Pluma', 'rating': 4.5},
  {'titulo': 'F.A.M.E.', 'artista': 'Maluma', 'rating': 4.3},
  {'titulo': 'Pa Las Baby\'s', 'artista': 'Fuerza Regida', 'rating': 4.4},
  {'titulo': 'Todo de mi', 'artista': 'Yeison Jiménez', 'rating': 4.2},
];

class DescubreScreen extends StatelessWidget {
  const DescubreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      body: Column(
        children: [
          const TopBarDescubre(),
          Expanded(
            child: ListView(
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  child: Text('Descubre', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                ),
                SizedBox(
                  height: 100,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: categorias.length,
                    itemBuilder: (context, index) => CategoriaCard(categoria: categorias[index]),
                  ),
                ),
                const SizedBox(height: 24),
                const SeccionHeader(titulo: 'Géneros'),
                GeneroGrid(generos: generos),
                const SizedBox(height: 24),
                const SeccionHeader(titulo: 'Nuevos lanzamientos'),
                SizedBox(
                  height: 210,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: nuevosLanzamientos.length,
                    itemBuilder: (context, index) {
                      final album = nuevosLanzamientos[index];
                      return NuevoLanzamientoCard(titulo: album['titulo'], artista: album['artista'], rating: album['rating']);
                    },
                  ),
                ),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TopBarDescubre extends StatelessWidget {
  const TopBarDescubre({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Row(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: const BoxDecoration(
              color: Color(0xFF1A1A1A),
              borderRadius: BorderRadius.only(bottomRight: Radius.circular(12)),
            ),
            child: Image.asset('assets/images/logo_beattreat.png'),
          ),
          Expanded(
            child: Container(
              height: 80,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: const BoxDecoration(
                color: Color(0xFF9B30D9),
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(12)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('BeatTreat', style: TextStyle(color: Colors.white, fontSize: 28)),
                  Row(
                    children: [
                      IconButton(icon: const Icon(Icons.search, color: Colors.white, size: 28), onPressed: () {}),
                      Container(
                        width: 36,
                        height: 36,
                        decoration: const BoxDecoration(color: Colors.white24, shape: BoxShape.circle),
                        child: const Icon(Icons.person, color: Colors.white, size: 20),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CategoriaCard extends StatelessWidget {
  final CategoriaUI categoria;
  const CategoriaCard({super.key, required this.categoria});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 100,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(color: Color(categoria.colorFondo), borderRadius: BorderRadius.circular(12)),
      alignment: Alignment.bottomLeft,
      padding: const EdgeInsets.all(12),
      child: Text(categoria.nombre, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500)),
    );
  }
}

class SeccionHeader extends StatelessWidget {
  final String titulo;
  const SeccionHeader({super.key, required this.titulo});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(titulo, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          const Icon(Icons.arrow_forward, color: Colors.white, size: 20),
        ],
      ),
    );
  }
}

class GeneroGrid extends StatelessWidget {
  final List<GeneroUI> generos;
  const GeneroGrid({super.key, required this.generos});

  @override
  Widget build(BuildContext context) {
    final filas = <List<GeneroUI>>[];
    for (var i = 0; i < generos.length; i += 2) {
      filas.add(generos.sublist(i, i + 2 <= generos.length ? i + 2 : generos.length));
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: filas.map((fila) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: fila.map((g) {
                return Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(right: 8),
                    height: 56,
                    decoration: BoxDecoration(color: Color(g.colorFondo), borderRadius: BorderRadius.circular(8)),
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(g.nombre, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                  ),
                );
              }).toList(),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class NuevoLanzamientoCard extends StatelessWidget {
  final String titulo;
  final String artista;
  final double rating;
  const NuevoLanzamientoCard({super.key, required this.titulo, required this.artista, required this.rating});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 140,
            height: 130,
            decoration: BoxDecoration(color: const Color(0xFF1A1A2E), borderRadius: BorderRadius.circular(8)),
            child: const Icon(Icons.album, color: Colors.white54, size: 52),
          ),
          const SizedBox(height: 6),
          Text(titulo, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500), maxLines: 1, overflow: TextOverflow.ellipsis),
          Text(artista, style: const TextStyle(color: Colors.white54, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis),
          Row(
            children: [
              const Icon(Icons.star, color: Colors.amber, size: 12),
              const SizedBox(width: 2),
              Text(rating.toString(), style: const TextStyle(color: Colors.white60, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}