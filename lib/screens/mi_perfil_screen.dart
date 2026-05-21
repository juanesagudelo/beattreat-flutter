import 'package:flutter/material.dart';

class MiResenaUI {
  final String albumTitulo;
  final String artista;
  final double rating;
  final String contenido;
  final String fecha;
  const MiResenaUI({required this.albumTitulo, required this.artista, required this.rating, required this.contenido, required this.fecha});
}

final List<MiResenaUI> misResenas = [
  MiResenaUI(albumTitulo: 'X100PRE', artista: 'Bad Bunny', rating: 4.6, contenido: 'Álbum debut que redefinió el reggaetón moderno. Cada canción es un hit.', fecha: '15 Mar 2024'),
  MiResenaUI(albumTitulo: 'Un Verano Sin Ti', artista: 'Bad Bunny', rating: 4.9, contenido: 'Una celebración de la cultura puertorriqueña. Obra maestra del género urbano.', fecha: '02 Mar 2024'),
  MiResenaUI(albumTitulo: 'A Night at the Opera', artista: 'Queen', rating: 4.9, contenido: 'Bohemian Rhapsody sola ya vale el álbum completo. Una joya del rock.', fecha: '20 Feb 2024'),
];

class MiPerfilScreen extends StatelessWidget {
  const MiPerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: _TopBarPerfil(),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF9B30D9),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: ListView(
        children: [
          Container(
            color: const Color(0xFF1A1A2E),
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Container(
                  width: 88,
                  height: 88,
                  decoration: const BoxDecoration(color: Color(0xFF2D2640), shape: BoxShape.circle),
                  child: const Icon(Icons.person, color: Colors.white54, size: 48),
                ),
                const SizedBox(height: 12),
                const Text('Juan Pérez', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                const Text('@juanperez', style: TextStyle(color: Color(0xFF888888), fontSize: 14)),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _EstadisticaItem(numero: '47', etiqueta: 'Reseñas'),
                    Container(width: 1, height: 36, color: Colors.white24),
                    _EstadisticaItem(numero: '128', etiqueta: 'Siguiendo'),
                    Container(width: 1, height: 36, color: Colors.white24),
                    _EstadisticaItem(numero: '84', etiqueta: 'Seguidores'),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFF9B30D9)),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    ),
                    child: const Text('Editar perfil', style: TextStyle(color: Color(0xFF9B30D9))),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(child: _AccesoRapidoCard(icon: Icons.emoji_events, label: 'Top Álbumes')),
                const SizedBox(width: 8),
                Expanded(child: _AccesoRapidoCard(icon: Icons.bar_chart, label: 'Estadísticas')),
                const SizedBox(width: 8),
                Expanded(child: _AccesoRapidoCard(icon: Icons.map, label: 'Mapa')),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text('Mis reseñas', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          ),
          ...misResenas.map((r) => ResenaCard(resena: r)),
          const SizedBox(height: 100),
        ],
      ),
    );
  }
}

class _TopBarPerfil extends StatelessWidget {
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
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: const BoxDecoration(
                color: Color(0xFF9B30D9),
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(12)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.arrow_back, color: Colors.white),
                  const SizedBox(width: 8),
                  const Expanded(child: Text('BeatTreat', style: TextStyle(color: Colors.white, fontSize: 26))),
                  Text('Mis reseñas', style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 14)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EstadisticaItem extends StatelessWidget {
  final String numero;
  final String etiqueta;
  const _EstadisticaItem({required this.numero, required this.etiqueta});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(numero, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
        Text(etiqueta, style: const TextStyle(color: Colors.white60, fontSize: 12)),
      ],
    );
  }
}

class _AccesoRapidoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  const _AccesoRapidoCard({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(color: const Color(0xFF1A1A2E), borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFF9B30D9), size: 24),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 11), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class ResenaCard extends StatelessWidget {
  final MiResenaUI resena;
  const ResenaCard({super.key, required this.resena});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFF1A1A2E), borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(color: const Color(0xFF2D2640), borderRadius: BorderRadius.circular(6)),
                child: const Icon(Icons.album, color: Colors.white54),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(resena.albumTitulo, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                    Text(resena.artista, style: const TextStyle(color: Colors.white60, fontSize: 13)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 14),
                      const SizedBox(width: 2),
                      Text(resena.rating.toString(), style: const TextStyle(color: Colors.white, fontSize: 14)),
                    ],
                  ),
                  Text(resena.fecha, style: const TextStyle(color: Colors.white60, fontSize: 11)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(resena.contenido, style: const TextStyle(color: Colors.white70, fontSize: 14), maxLines: 3, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(icon: const Icon(Icons.edit, color: Colors.white54, size: 18), onPressed: () {}),
              IconButton(icon: const Icon(Icons.delete, color: Color(0xFFCF6679), size: 18), onPressed: () {}),
            ],
          ),
        ],
      ),
    );
  }
}