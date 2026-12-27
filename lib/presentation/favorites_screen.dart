import 'package:flutter/material.dart';
import '../data/favorites_storage.dart';
import '../domain/character.dart';
import 'detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  final List<Character> characters;

  const FavoritesScreen({super.key, required this.characters});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  FavoritesStorage storage = FavoritesStorage();
  List<String> favorites = [];

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    favorites = await storage.load();
    setState(() {});
  }

  void removeFavorite(int id) {
    setState(() {
      favorites.remove('$id');
    });
    storage.save(favorites);
  }

  @override
  Widget build(BuildContext context) {
    List<Character> list = [];
    for (var c in widget.characters) {
      if (favorites.contains('${c.id}')) {
        list.add(c);
      }
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Избранное')),
      body: list.isEmpty
          ? const Center(child: Text('Пока пусто'))
          : ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, index) {
                Character c = list[index];
                return ListTile(
                  leading: Image.network(c.image),
                  title: Text(c.name),
                  subtitle: Text(c.status),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => removeFavorite(c.id),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailScreen(id: c.id),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
