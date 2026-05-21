import 'package:flutter/material.dart';

class CancionUI {
  final int numero;
  final String titulo;
  final String duracion;
  const CancionUI({required this.numero, required this.titulo, required this.duracion});
}

class ResenaDetalleUI {
  final String autor;
  final String contenido;
  final double rating;
  final String fecha;
  const ResenaDetalleUI({required this.autor, required this.contenido, required this.rating, required this.fecha});
}

const albumTitulo = 'X100PRE';
const albumArtista = 'Bad Bunny';
const albumAnio = '2018';
const albumGenero = 'Reggaetón / Trap Latino';
const albumRating = 4.6;
const albumTotalResenas = 1850;

final List<CancionUI> canciones = [
  CancionUI(numero: 1, titulo: 'Ni Bien Ni Mal', duracion: '2:44'),
  CancionUI(numero: 2, titulo: 'Estamos Bien', duracion: '3:28'),
  CancionUI(numero: 3, titulo: 'Caro', duracion: '2:58'),
  CancionUI(numero: 4, titulo: 'La Romana', duracion: '2:52'),
  CancionUI(numero: 5, titulo: 'Amorfoda', duracion: '3:06'),
  CancionUI(numero: 6, titulo: 'Solo de Mi', duracion: '2:59'),
  CancionUI(numero: 7, titulo: 'Mía', duracion: '3:20'),
  CancionUI(numero: 8, titulo: 'Otra Noche en Miami', duracion: '3:14'),
  CancionUI(numero: 9, titulo: 'Si Tu Novio Te Deja Sola', duracion: '3:05'),
  CancionUI(numero: 10, titulo: 'Sensualidad', duracion: '3:35'),
];

final List<ResenaDetalleUI> resenas = [
  ResenaDetalleUI(autor: 'Carlos Medina', contenido: 'Sin duda alguna, el mejor álbum de los Beatles y uno de los más grandes en la historia del rock.', rating: 5.0, fecha: '12 Mar 2024'),
  ResenaDetalleUI(autor: 'María López', contenido: 'La producción de George Martin en su máximo esplendor.', rating: 4.8, fecha: '05 Mar 2024'),
  ResenaDetalleUI(autor: 'Andrés Torres', contenido: 'El medley del lado B es una experiencia musical única que no ha sido igualada.', rating: 5.0, fecha: '28 Feb 2024'),
];

class AlbumDetalleScreen extends StatelessWidget {
  const AlbumDetalleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      body: ListView(
        children: [
          _AlbumPortadaHeader(),
          _AlbumInfoSection(),
          _BotonVerResenas(),
          _BotonEscribirResena(),
          const SizedBox(height: 20),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text('Canciones', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 8),
          ...canciones.map((c) => CancionItem(cancion: c)),
          const SizedBox(height: 24),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text('Reseñas', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 8),
          ...resenas.map((r) => ResenaItem(resena: r)),
          const SizedBox(height: 100),
        ],
      ),
    );
  }
}

class _AlbumPortadaHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 300,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF1A1A2E), Color(0xFF0D0D0D)],
            ),
          ),
          child: Center(
            child: Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                color: const Color(0xFF2D2640),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 20, offset: const Offset(0, 10))],
              ),
              child: const Icon(Icons.album, color: Colors.white54, size: 80),
            ),
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Container(
              decoration: const BoxDecoration(color: Colors.black38, shape: BoxShape.circle),
              child: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () {}),
            ),
          ),
        ),
        SafeArea(
          child: Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Container(
                decoration: const BoxDecoration(color: Colors.black38, shape: BoxShape.circle),
                child: IconButton(icon: const Icon(Icons.favorite_border, color: Colors.white), onPressed: () {}),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _AlbumInfoSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(albumTitulo, style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          const Text(albumArtista, style: TextStyle(color: Color(0xFF9B30D9), fontSize: 16, fontWeight: FontWeight.w500)),
          const SizedBox(height: 8),
          Row(
            children: [
              _InfoChip(label: albumAnio),
              const SizedBox(width: 8),
              _InfoChip(label: albumGenero),
              const SizedBox(width: 12),
              const Icon(Icons.star, color: Colors.amber, size: 18),
              const SizedBox(width: 4),
              const Text('$albumRating', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(width: 4),
              const Text('($albumTotalResenas reseñas)', style: TextStyle(color: Colors.white54, fontSize: 13)),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final String label;
  const _InfoChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: const Color(0xFF2D2640), borderRadius: BorderRadius.circular(20)),
      child: Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
    );
  }
}

class _BotonVerResenas extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: const Color(0xFF1A1A2E), borderRadius: BorderRadius.circular(12)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Ver todas las reseñas', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                Text('$albumTotalResenas reseñas • $albumRating promedio', style: TextStyle(color: Colors.white54, fontSize: 13)),
              ],
            ),
            Row(
              children: List.generate(5, (i) => Icon(i < albumRating.floor() ? Icons.star : Icons.star_border, color: Colors.amber, size: 18)),
            ),
          ],
        ),
      ),
    );
  }
}

class _BotonEscribirResena extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(color: const Color(0xFF2D2640), borderRadius: BorderRadius.circular(14)),
        child: const Row(
          children: [
            Icon(Icons.edit, color: Color(0xFF9B30D9), size: 20),
            SizedBox(width: 10),
            Text('Escribir reseña', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}

class CancionItem extends StatelessWidget {
  final CancionUI cancion;
  const CancionItem({super.key, required this.cancion});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      child: Row(
        children: [
          SizedBox(width: 28, child: Text('${cancion.numero}', style: const TextStyle(color: Colors.white54, fontSize: 14), textAlign: TextAlign.center)),
          const SizedBox(width: 12),
          Expanded(child: Text(cancion.titulo, style: const TextStyle(color: Colors.white, fontSize: 15), maxLines: 1, overflow: TextOverflow.ellipsis)),
          Text(cancion.duracion, style: const TextStyle(color: Colors.white54, fontSize: 13)),
          const SizedBox(width: 8),
          const Icon(Icons.more_vert, color: Colors.white38, size: 18),
        ],
      ),
    );
  }
}

class ResenaItem extends StatelessWidget {
  final ResenaDetalleUI resena;
  const ResenaItem({super.key, required this.resena});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: const Color(0xFF1A1A2E), borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(color: Color(0xFF9B30D9), shape: BoxShape.circle),
                child: Center(child: Text(resena.autor[0].toUpperCase(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(resena.autor, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                    Text(resena.fecha, style: const TextStyle(color: Colors.white54, fontSize: 11)),
                  ],
                ),
              ),
              Row(children: List.generate(5, (i) => Icon(i < resena.rating ? Icons.star : Icons.star_border, color: Colors.amber, size: 14))),
            ],
          ),
          const SizedBox(height: 10),
          Text(resena.contenido, style: const TextStyle(color: Colors.white70, fontSize: 14)),
          const SizedBox(height: 8),
          const Row(
            children: [
              Icon(Icons.thumb_up_outlined, color: Colors.white38, size: 16),
              SizedBox(width: 4),
              Text('Útil', style: TextStyle(color: Colors.white38, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}