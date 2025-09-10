import 'dart:convert';

import 'package:dragon_ball_app/models/character.dart';
import 'package:http/http.dart' as http;

class ApiService {
static const String _baseURL =
'https://dragon-ball-api-055bab372b94.herokuapp.com/api';
static Future<List<Character>> fetchCharacters() async {
 final uri = Uri.parse('$_baseURL/characters');
 final resp = await http.get(uri);
 if (resp.statusCode != 200) {
 throw Exception('Erro ao chamar API: ${resp.statusCode}');
 }
 List<dynamic> items = json.decode(resp.body);
 return items
 .map((e) => Character.fromJson(e))
 .whereType<Character>()
 .toList();
 }
}