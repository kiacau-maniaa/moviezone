import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../services/movie_api.dart';

class DetailScreen extends StatefulWidget {
  final String slug;
  const DetailScreen({super.key, required this.slug});
  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late Future<Map<String, dynamic>> future;
  @override
  void initState() {
    super.initState();
    future = MovieApi.detail(widget.slug);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Movie Detail')),
        body: FutureBuilder<Map<String, dynamic>>(
          future: future,
          builder: (context, snap) {
            if (snap.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snap.hasError) return Center(child: Text(snap.error.toString()));
            final data = snap.data ?? {};
            final poster = MovieApi.image(data);
            final title = MovieApi.title(data);
            final overview =
                (data['overview'] ?? data['description'] ?? 'Sinopsis belum tersedia.')
                    .toString();
            return ListView(
              padding: const EdgeInsets.all(18),
              children: [
                if (poster.startsWith('http'))
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: CachedNetworkImage(
                      imageUrl: poster,
                      height: 300,
                      fit: BoxFit.contain,
                      errorWidget: (_, __, ___) => const SizedBox(height: 120),
                    ),
                  ),
                const SizedBox(height: 20),
                Text(title,
                    style: const TextStyle(
                        fontSize: 25, fontWeight: FontWeight.w900)),
                const SizedBox(height: 10),
                Text(overview,
                    style: const TextStyle(
                        color: Colors.white70, height: 1.5, fontSize: 14)),
                const SizedBox(height: 18),
                const Text(
                  'Informasi tontonan dan tautan resmi akan ditampilkan jika disediakan oleh sumber data.',
                  style: TextStyle(color: Colors.white54),
                ),
              ],
            );
          },
        ),
      );
}
