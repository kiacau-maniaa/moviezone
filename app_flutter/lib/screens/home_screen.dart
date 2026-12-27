import 'package:flutter/material.dart';
import '../services/movie_api.dart';
import '../widgets/movie_card.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int tab = 0;
  late Future<List<dynamic>> trending;
  late Future<List<dynamic>> popular;
  late Future<List<dynamic>> latest;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    trending = MovieApi.catalog('trending');
    popular = MovieApi.catalog('popular');
    latest = MovieApi.catalog('latest');
  }

  Future<void> _refresh() async {
    setState(_load);
    await Future.wait([trending, popular, latest]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MOVIEZONE',
            style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2)),
        titleTextStyle: const TextStyle(color: Colors.white, fontSize: 20),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const SearchScreen())),
          )
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        color: const Color(0xFFE50914),
        child: ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            Container(
              margin: const EdgeInsets.fromLTRB(16, 8, 16, 22),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: const LinearGradient(
                  colors: [Color(0xFF5B080D), Color(0xFF191010)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('YOUR CINEMA, ANYTIME',
                        style: TextStyle(
                            color: Colors.white70,
                            letterSpacing: 2,
                            fontSize: 10)),
                    SizedBox(height: 8),
                    Text('Discover Movies.',
                        style: TextStyle(
                            fontSize: 25, fontWeight: FontWeight.w900)),
                    SizedBox(height: 5),
                    Text('Temukan film dan series favoritmu.',
                        style: TextStyle(color: Colors.white70)),
                  ]),
            ),
            _section('Trending Now', trending),
            _section('Popular Movies', popular),
            _section('Latest Releases', latest),
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 24, 16, 4),
              child: Text('Developer: CihuyOnly',
                  style: TextStyle(color: Colors.white54, fontSize: 11)),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text('Original scraper: IzzXd',
                  style: TextStyle(color: Colors.white54, fontSize: 11)),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text('Developer channel: t.me/aboutmecihuy',
                  style: TextStyle(color: Colors.white54, fontSize: 11)),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text('Original channel: WhatsApp MovieZone source',
                  style: TextStyle(color: Colors.white54, fontSize: 11)),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) {
          setState(() => tab = v);
          if (v == 1) {
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => const SearchScreen()));
          }
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
        ],
      ),
    );
  }

  Widget _section(String title, Future<List<dynamic>> future) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: Row(children: [
            Container(
                width: 4,
                height: 19,
                decoration: BoxDecoration(
                    color: const Color(0xFFE50914),
                    borderRadius: BorderRadius.circular(4))),
            const SizedBox(width: 9),
            Text(title,
                style:
                    const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          ]),
        ),
        SizedBox(
          height: 205,
          child: FutureBuilder<List<dynamic>>(
            future: future,
            builder: (context, snap) {
              if (snap.connectionState == ConnectionState.waiting) {
                return const Center(
                    child: CircularProgressIndicator(color: Color(0xFFE50914)));
              }
              if (snap.hasError) {
                return Center(
                    child: Text(snap.error.toString(),
                        style: const TextStyle(color: Colors.white54),
                        textAlign: TextAlign.center));
              }
              final items = snap.data ?? [];
              if (items.isEmpty) {
                return const Center(
                    child: Text('Belum ada data.',
                        style: TextStyle(color: Colors.white54)));
              }
              return ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: items.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (_, i) => MovieCard(movie: items[i]),
              );
            },
          ),
        ),
      ]),
    );
  }
}
