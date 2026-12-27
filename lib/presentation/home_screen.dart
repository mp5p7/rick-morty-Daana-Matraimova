import 'package:flutter/material.dart';
import '../data/character_api.dart';
import '../data/favorites_storage.dart';
import '../domain/character.dart';
import 'detail_screen.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  CharacterApi api = CharacterApi();
  FavoritesStorage storage = FavoritesStorage();

  List<Character> characters = [];
  List<String> favorites = [];
  bool isLoading = true;
  String error = '';

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    setState(() {
      isLoading = true;
      error = '';
    });
    try {
      characters = await api.getCharacters();
      favorites = await storage.load();
    } catch (e) {
      error = 'Не удалось загрузить данные';
    }
    setState(() {
      isLoading = false;
    });
  }

  void toggleFavorite(int id) {
    setState(() {
      if (favorites.contains('$id')) {
        favorites.remove('$id');
      } else {
        favorites.add('$id');
      }
    });
    storage.save(favorites);
  }

  Future<void> openFavorites() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FavoritesScreen(characters: characters),
      ),
    );
    favorites = await storage.load();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Персонажи'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: isLoading || error != '' ? null : openFavorites,
          ),
        ],
      ),
      body: buildBody(),
    );
  }

  Widget buildBody() {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (error != '') {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(error),
            ElevatedButton(
              onPressed: loadData,
              child: const Text('Повторить'),
            ),
          ],
        ),
      );
    }
    return ListView.builder(
      itemCount: characters.length,
      itemBuilder: (context, index) {
        Character c = characters[index];
        bool isFavorite = favorites.contains('${c.id}');
        return ListTile(
          leading: Image.network(c.image),
          title: Text(c.name),
          subtitle: Text(c.status),
          trailing: IconButton(
            icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
            onPressed: () => toggleFavorite(c.id),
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
    );
  }
}
