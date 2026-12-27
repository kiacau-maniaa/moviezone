import 'package:flutter/material.dart';
import '../services/movie_api.dart';
import '../widgets/movie_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final controller = TextEditingController();
  Future<List<dynamic>>? result;

  void search() {
    final q = controller.text.trim();
    if (q.isEmpty) return;
    setState(() => result = MovieApi.search(q));
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Search Movies')),
        body: Column(children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: controller,
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => search(),
              decoration: InputDecoration(
                hintText: 'Cari judul film...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                    onPressed: search, icon: const Icon(Icons.arrow_forward)),
                filled: true,
                fillColor: const Color(0xFF1A1A1A),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none),
              ),
            ),
          ),
          Expanded(
            child: result == null
                ? const Center(
                    child: Text('Masukkan judul film untuk mencari.',
                        style: TextStyle(color: Colors.white54)))
                : FutureBuilder<List<dynamic>>(
                    future: result,
                    builder: (context, snap) {
                      if (snap.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (snap.hasError) {
                        return Center(child: Text(snap.error.toString()));
                      }
                      final items = snap.data ?? [];
                      if (items.isEmpty) {
                        return const Center(child: Text('Film tidak ditemukan.'));
                      }
                      return GridView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: items.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          childAspectRatio: .53,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),
                        itemBuilder: (_, i) => MovieCard(movie: items[i]),
                      );
                    },
                  ),
          ),
        ]),
      );
}
