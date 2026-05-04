import 'package:flutter/material.dart';
import '../models/pokemon.dart';

class DetailScreen extends StatelessWidget {
  final Pokemon pokemon;

  const DetailScreen({Key? key, required this.pokemon}) : super(key: key);

  Color _typeColor(String type) {
    if (type.contains('Fire')) return const Color(0xFFE8603C);
    if (type.contains('Water')) return const Color(0xFF3A84C9);
    if (type.contains('Grass')) return const Color(0xFF3DAD72);
    if (type.contains('Electric')) return const Color(0xFFD4A017);
    if (type.contains('Ghost')) return const Color(0xFF6A5ACD);
    if (type.contains('Dragon')) return const Color(0xFF5B3FDE);
    if (type.contains('Fighting')) return const Color(0xFFC0392B);
    if (type.contains('Psychic')) return const Color(0xFFD63384);
    if (type.contains('Rock')) return const Color(0xFF8B7355);
    if (type.contains('Dark')) return const Color(0xFF3D3B5C);
    if (type.contains('Steel')) return const Color(0xFF6C7A8F);
    if (type.contains('Normal')) return const Color(0xFF7A7A5A);
    if (type.contains('Poison')) return const Color(0xFF8B5CF6);
    return const Color(0xFF6B7280);
  }

  Widget _bentoCard({
    required String emoji,
    required String title,
    required String content,
    required Color color,
    int flex = 1,
  }) {
    return Expanded(
      flex: 2,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
  title,
  style: TextStyle(
    fontWeight: FontWeight.w700,
    fontSize: 13,
    color: color,
  ),
),
            const SizedBox(height: 10),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  content,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF3C3C43),
                    height: 1.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final color = _typeColor(pokemon.type);

    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F7),
      body: SafeArea(
        child: Column(
          children: [
            // ── Top Bar ──
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        size: 16,
                        color: Color(0xFF1C1C1E),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      pokemon.name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1C1C1E),
                        letterSpacing: -0.3,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      pokemon.type,
                      style: TextStyle(
                        color: color,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // ── Hero Image Card ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Container(
                  height: 180,
                  width: double.infinity,
                  color: color.withOpacity(0.1),
                  child: Image.asset(
                    pokemon.imagePath,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Center(
                      child: Text('❓', style: TextStyle(fontSize: 64)),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ── Bento Grid ──
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Row(
                  children: [
                    // Left column
                    Expanded(
                      child: Column(
                        children: [
                          _bentoCard(
                            emoji: '',
                            title: 'Deskripsi',
                            content: pokemon.description,
                            color: const Color(0xFF3A84C9),
                            flex: 3,
                          ),
                          const SizedBox(height: 10),
                          _bentoCard(
                            emoji: '',
                            title: 'Weakness',
                            content: pokemon.weakness,
                            color: const Color(0xFFC0392B),
                            flex: 2,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    // Right column
                    Expanded(
                      child: Column(
                        children: [
                          _bentoCard(
                            emoji: '',
                            title: 'Role & Partner',
                            content:
                                '${pokemon.role}\n\n Partner:\n${pokemon.partners}',
                            color: const Color(0xFFE8603C),
                            flex: 3,
                          ),
                          const SizedBox(height: 10),
                          _bentoCard(
                            emoji: '',
                            title: 'Stats',
                            content: pokemon.stats,
                            color: const Color(0xFF3DAD72),
                            flex: 2,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}