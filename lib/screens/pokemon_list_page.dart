import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/pokemon.dart';
import '../services/pokemon_api.dart';
import '../widgets/pokemon_card.dart';

class PokemonListPage extends StatefulWidget {
  const PokemonListPage({super.key});

  @override
  State<PokemonListPage> createState() => _PokemonListPageState();
}

class _PokemonListPageState extends State<PokemonListPage> {
  static const String _firstPageUrl =
      'https://pokeapi.co/api/v2/pokemon/?limit=20&offset=0';

  final PokemonApi _pokemonApi = PokemonApi();
  final ScrollController _scrollController = ScrollController();
  final List<Pokemon> _pokemons = [];

  String? _nextUrl = _firstPageUrl;
  String? _errorMessage;
  bool _isLoading = false;
  bool _isLoadingMore = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _loadPokemons();
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final nearBottom = _scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200;

    if (nearBottom &&
        !_isLoading &&
        !_isLoadingMore &&
        _nextUrl != null) {
      _loadMorePokemons();
    }
  }

  Future<void> _loadPokemons() async {
    if (_isLoading || _isLoadingMore) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _pokemons.clear();
      _nextUrl = _firstPageUrl;
    });

    await _loadPage(reset: true);
  }

  Future<void> _loadMorePokemons() async {
    if (_isLoadingMore || _nextUrl == null) return;

    setState(() {
      _isLoadingMore = true;
    });

    await _loadPage(reset: false);
  }

  Future<void> _loadPage({required bool reset}) async {
    try {
      final url = reset ? _firstPageUrl : _nextUrl;
      if (url == null) return;

      final page = await _pokemonApi.fetchPage(url);

      if (!mounted) return;

      setState(() {
        _pokemons.addAll(page.pokemons);
        _nextUrl = page.nextUrl;
        _errorMessage = null;
      });
    } catch (_) {
      if (!mounted) return;

      if (reset) {
        setState(() {
          _errorMessage =
              'Daftar Pokémon gagal dimuat. Periksa koneksi internet, lalu coba lagi.';
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Gagal memuat daftar Pokémon berikutnya.'),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _isLoadingMore = false;
        });
      }
    }
  }

  Future<void> _copyDetailUrl(Pokemon pokemon) async {
    await Clipboard.setData(
      ClipboardData(text: pokemon.detailUrl),
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('URL ${pokemon.displayName} berhasil disalin'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF202A44),
      ),
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 14),
          Text('Memuat daftar Pokémon...'),
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.cloud_off_rounded,
              size: 56,
              color: Color(0xFFE34B4B),
            ),
            const SizedBox(height: 14),
            Text(
              _errorMessage ?? 'Terjadi kesalahan.',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF46516A),
                height: 1.5,
              ),
            ),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: _loadPokemons,
              icon: const Icon(Icons.refresh),
              label: const Text('Coba lagi'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 20, 18, 12),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Daftar Pokémon',
                  style: TextStyle(
                    color: Color(0xFF202A44),
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Data dari PokeAPI',
                  style: TextStyle(
                    color: Color(0xFF74809A),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFFFE9E7),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${_pokemons.length} dimuat',
              style: const TextStyle(
                color: Color(0xFFB83838),
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEmpty = _pokemons.isEmpty;

    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Pokémon Explorer',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              'Kenali Pokémon satu per satu',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.normal,
                color: Color(0xFFD8DFEF),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Muat ulang',
            onPressed: _isLoading ? null : _loadPokemons,
            icon: const Icon(Icons.refresh_rounded),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: Column(
        children: [
          _buildListHeader(),
          Expanded(
            child: _isLoading && isEmpty
                ? _buildLoadingState()
                : _errorMessage != null && isEmpty
                    ? _buildErrorState()
                    : RefreshIndicator(
                        onRefresh: _loadPokemons,
                        child: ListView.builder(
                          controller: _scrollController,
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.fromLTRB(12, 4, 12, 20),
                          itemCount:
                              _pokemons.length + (_isLoadingMore ? 1 : 0),
                          itemBuilder: (context, index) {
                            if (index >= _pokemons.length) {
                              return const Padding(
                                padding: EdgeInsets.all(20),
                                child: Center(
                                  child: CircularProgressIndicator(),
                                ),
                              );
                            }

                            final pokemon = _pokemons[index];

                            return PokemonCard(
                              pokemon: pokemon,
                              onCopy: () => _copyDetailUrl(pokemon),
                            );
                          },
                        ),
                      ),
          ),
        ],
      ),
    );
  }
}