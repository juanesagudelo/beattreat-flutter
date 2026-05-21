import 'package:flutter/material.dart';

class AlbumUI {
  final int id;
  final String titulo;
  final double rating;
  const AlbumUI({required this.id, required this.titulo, required this.rating});
}

class ArtistaUI {
  final int id;
  final String nombre;
  final List<AlbumUI> albums;
  const ArtistaUI({required this.id, required this.nombre, required this.albums});
}

final List<ArtistaUI> artistasData = [
  ArtistaUI(id: 1, nombre: 'Bad Bunny', albums: [
    AlbumUI(id: 2, titulo: 'Un Verano Sin Ti', rating: 4.7),
  ]),
  ArtistaUI(id: 2, nombre: 'Peso Pluma', albums: [
    AlbumUI(id: 6, titulo: 'Génesis', rating: 4.5),
  ]),
  ArtistaUI(id: 3, nombre: 'Maluma', albums: [
    AlbumUI(id: 7, titulo: 'F.A.M.E.', rating: 4.3),
  ]),
  ArtistaUI(id: 4, nombre: 'Fuerza Regida', albums: [
    AlbumUI(id: 8, titulo: 'Pa Las Baby\'s', rating: 4.4),
  ]),
  ArtistaUI(id: 5, nombre: 'Yeison Jiménez', albums: [
    AlbumUI(id: 9, titulo: 'Todo de mi', rating: 4.2),
  ]),
];

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      body: Column(
        children: [
          const TopBarHome(),
          Expanded(
            child: ListView(
              children: [
                ...artistasData.map((a) => ArtistaSection(artista: a)),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TopBarHome extends StatelessWidget {
  const TopBarHome({super.key});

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
                  const Text('BeatTreat', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w600)),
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

class ArtistaSection extends StatelessWidget {
  final ArtistaUI artista;
  const ArtistaSection({super.key, required this.artista});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: const BoxDecoration(color: Color(0xFF9B30D9), shape: BoxShape.circle),
                  child: const Icon(Icons.person, color: Colors.white),
                ),
                const SizedBox(width: 12),
                Text(artista.nombre, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                const Spacer(),
                const Icon(Icons.arrow_forward, color: Colors.white, size: 20),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 180,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: artista.albums.length,
              itemBuilder: (context, index) => AlbumCard(album: artista.albums[index]),
            ),
          ),
        ],
      ),
    );
  }
}

class AlbumCard extends StatelessWidget {
  final AlbumUI album;
  const AlbumCard({super.key, required this.album});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 130,
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 130,
            height: 110,
            decoration: BoxDecoration(color: const Color(0xFF1A1A2E), borderRadius: BorderRadius.circular(8)),
            child: const Icon(Icons.album, color: Colors.white54, size: 48),
          ),
          const SizedBox(height: 6),
          Text(album.titulo, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500), maxLines: 1, overflow: TextOverflow.ellipsis),
          Row(
            children: [
              const Icon(Icons.star, color: Colors.amber, size: 12),
              const SizedBox(width: 2),
              Text(album.rating.toString(), style: const TextStyle(color: Colors.white60, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}