import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'models/pokemon_card.dart';

Future<List<PokemonCard>> fetchPokemonData() async {
  final response = await http.Client().get(
    Uri.parse('https://api.tcgdex.net/v2/en/sets/sv03.5'),
  );

  // Parsing the JSON in the background using compute()
  // to avoid app freeze while processing
  // See https://docs.flutter.dev/cookbook/networking/background-parsing
  return compute(parsePokemonCards, response.body);
}

Future<String> fetchFullPokemonCard(String id) async {
  final response = await http.Client().get(
    Uri.parse('https://api.tcgdex.net/v2/en/cards/$id'),
  );

  return response.body;
}

List<PokemonCard> parsePokemonCards(String responseBody) async {
  final parsed = jsonDecode(responseBody) as Map<String, dynamic>;

  final futures = parsed['cards'].map<Future<PokemonCard>>((json) async {
    final fullCard = await fetchFullPokemonCard(json['id']);
    return PokemonCard.fromJson(jsonDecode(fullCard));
  });

  final cards = await Future.wait(futures.cast<Future<PokemonCard>>().toList());

  return cards;
}
