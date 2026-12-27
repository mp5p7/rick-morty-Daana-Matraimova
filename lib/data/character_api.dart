import 'package:dio/dio.dart';
import '../domain/character.dart';

class CharacterApi {
  Dio dio = Dio();
  String url = 'https://rickandmortyapi.com/api/character';

  Future<List<Character>> getCharacters() async {
    var response = await dio.get(url);
    List<Character> characters = [];
    for (var item in response.data['results']) {
      characters.add(makeCharacter(item));
    }
    return characters;
  }

  Future<Character> getCharacter(int id) async {
    var response = await dio.get('$url/$id');
    return makeCharacter(response.data);
  }

  Character makeCharacter(var item) {
    return Character(
      item['id'],
      item['name'],
      item['status'],
      item['species'],
      item['gender'],
      item['origin']['name'],
      item['location']['name'],
      item['image'],
    );
  }
}
