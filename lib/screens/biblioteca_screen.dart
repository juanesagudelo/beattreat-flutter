import 'package:flutter/material.dart';

class PlaylistUI {
  final String titulo;
  final String subtitulo;
  final int canciones;
  const PlaylistUI({required this.titulo, required this.subtitulo, required this.canciones});
}

final List<PlaylistUI> playlists = [
  PlaylistUI(titulo: 'Favoritas', subtitulo: 'Mi colección', canciones: 47),
  PlaylistUI(titulo: 'Rock Clásico', subtitulo: 'Años 70-90', canciones: 32),
  PlaylistUI(titulo: 'Para el gym', subtitulo: 'Energía total', canciones: 25),
  PlaylistUI(titulo: 'Chill Vibes', subtitulo: 'Relajación', canciones: 19),
];

class BibliotecaScreen extends StatelessWidget {
  const BibliotecaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      body: ListView(
        children: [
          Stack(
            children: [
              Container(height: 200, color: const Color(0xFF0D0D0D)),
              Container(
                height: 200,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.black, Colors.transparent, const Color(0xFF1A1A1A)],
                    stops: const [0.0, 0.5, 1.0],
                  ),
                ),
              ),
              Positioned(
                top: 48,
                left: 16,
                right: 16,
                child: TextField(
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Buscar playlists en tu biblioteca',
                    hintStyle: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 14),
                    prefixIcon: const Icon(Icons.search, color: Colors.white),
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.3),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
                  ),
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text('Biblioteca', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
          ),
          ItemBiblioteca(icon: Icons.favorite, titulo: 'Canciones guardadas', subtitulo: '128 canciones', showCloud: true),
          ItemBiblioteca(icon: Icons.person, titulo: 'Artistas', subtitulo: '24 artistas', showCloud: false),
          ItemBiblioteca(icon: Icons.album, titulo: 'Álbumes', subtitulo: '15 álbumes', showCloud: false),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Playlists', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                Icon(Icons.view_list, color: Colors.white, size: 28),
              ],
            ),
          ),
          ...playlists.map((p) => PlaylistItem(playlist: p)),
          const CrearPlaylistItem(),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}

class ItemBiblioteca extends StatelessWidget {
  final IconData icon;
  final String titulo;
  final String subtitulo;
  final bool showCloud;
  const ItemBiblioteca({super.key, required this.icon, required this.titulo, required this.subtitulo, required this.showCloud});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(color: const Color(0xFF2A2A2A), borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, color: Colors.white54, size: 28),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(titulo, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500)),
                Text(subtitulo, style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 14)),
              ],
            ),
          ),
          if (showCloud) const Icon(Icons.cloud, color: Colors.white, size: 28),
        ],
      ),
    );
  }
}

class PlaylistItem extends StatelessWidget {
  final PlaylistUI playlist;
  const PlaylistItem({super.key, required this.playlist});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(color: const Color(0xFF1A1A2E), borderRadius: BorderRadius.circular(8)),
            child: const Icon(Icons.queue_music, color: Colors.white54, size: 28),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(playlist.titulo, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500)),
                Text('${playlist.subtitulo} • ${playlist.canciones} canciones', style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 14)),
              ],
            ),
          ),
          Icon(Icons.more_vert, color: Colors.white.withOpacity(0.6)),
        ],
      ),
    );
  }
}

class CrearPlaylistItem extends StatelessWidget {
  const CrearPlaylistItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(color: const Color(0xFF2A2A2A), borderRadius: BorderRadius.circular(8)),
            child: const Icon(Icons.add, color: Colors.white, size: 32),
          ),
          const SizedBox(width: 12),
          const Text('Crear playlist', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}