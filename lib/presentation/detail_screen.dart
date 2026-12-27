import 'package:flutter/material.dart';
import '../data/character_api.dart';
import '../domain/character.dart';

class DetailScreen extends StatefulWidget {
  final int id;

  const DetailScreen({super.key, required this.id});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  CharacterApi api = CharacterApi();

  Character? character;
  String error = '';

  @override
  void initState() {
    super.initState();
    loadCharacter();
  }

  Future<void> loadCharacter() async {
    try {
      character = await api.getCharacter(widget.id);
    } catch (e) {
      error = 'Не удалось загрузить данные';
    }
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Детали')),
      body: buildBody(),
    );
  }

  Widget buildBody() {
    if (error != '') {
      return Center(child: Text(error));
    }
    if (character == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Image.network(character!.image, height: 300),
        const SizedBox(height: 16),
        Text(character!.name, style: const TextStyle(fontSize: 24)),
        Text('Вид: ${character!.species}'),
        Text('Пол: ${character!.gender}'),
        Text('Происхождение: ${character!.origin}'),
        Text('Местоположение: ${character!.location}'),
      ],
    );
  }
}
