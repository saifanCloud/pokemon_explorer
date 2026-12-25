import 'package:flutter/material.dart';

import '../models/pokemon.dart';

class PokemonCard extends StatelessWidget {
  const PokemonCard({
    required this.pokemon,
    required this.onCopy,
    super.key,
  });

  final Pokemon pokemon;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 7),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE8ECF3)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A202A44),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: const BoxDecoration(
                  color: Color(0xFFFFE9E7),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.catching_pokemon_rounded,
                  color: Color(0xFFE34B4B),
                  size: 29,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  pokemon.displayName,
                  style: const TextStyle(
                    color: Color(0xFF202A44),
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                '#${pokemon.idLabel}',
                style: const TextStyle(
                  color: Color(0xFF8A94A8),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.fromLTRB(12, 10, 6, 10),
            decoration: BoxDecoration(
              color: const Color(0xFFF5F7FB),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'DETAIL URL',
                        style: TextStyle(
                          color: Color(0xFF74809A),
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.8,
                        ),
                      ),
                      const SizedBox(height: 5),
                      SelectableText(
                        pokemon.detailUrl,
                        style: const TextStyle(
                          color: Color(0xFF3D659B),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Salin URL',
                  onPressed: onCopy,
                  icon: const Icon(
                    Icons.copy_rounded,
                    color: Color(0xFF46516A),
                    size: 20,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}