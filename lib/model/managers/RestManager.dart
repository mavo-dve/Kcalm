import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:kcalm/model/objects/Food.dart';
import 'package:kcalm/model/objects/FoodSearchResult.dart';
import 'package:kcalm/model/support/Constants.dart';

class RestManager {

  final http.Client _client;

  RestManager({http.Client? client}) : _client = client ?? http.Client();

  Map<String, String> get _intestazioni => {'User-Agent': ConfigApi.userAgent};

  ///Ricerca
  Future<List<FoodSearchResult>> cercaAlimenti(String testo) async{
    final url = Uri.parse(ConfigApi.urlRicerca).replace(queryParameters: {
      'q': testo,
      'page_size': '50',
      'langs': 'it'
    });
    final risposta = await _client.get(url, headers: _intestazioni);
    if(risposta.statusCode != 200){
      throw Exception('Ricerca non riuscita: ${risposta.statusCode}');
    }

    final dati = jsonDecode(risposta.body) as Map<String, dynamic>;
    final risultati = (dati['hits'] as List?) ?? [];
    // scarto i prodotti senza kcal: non si potrebbero aggiungere al diario
    final completi = risultati.where((r) => r['nutriments']?['energy-kcal_100g'] != null);
    return completi.map( (r) => FoodSearchResult(
      codiceBarre: r['code'] as String,
      nome: r['product_name'] as String? ?? '',
      marca: _marcaDaLista(r['brands'])
    )).toList();
  }

  ///Food completo trovato tramite codice a barre
  Future<Food?> foodDaBarCode(String barcode) async{
    final url = Uri.parse('${ConfigApi.urlFood}/$barcode.json').replace(queryParameters: {'fields':'code,product_name,brands,nutriments'});
    final risposta = await _client.get(url, headers: _intestazioni);
    if(risposta.statusCode == 404) return null; // prodotto non trovato
    if(risposta.statusCode != 200){ // per esempio 429: troppe richieste
      throw Exception('Lettura non riuscita: ${risposta.statusCode}');
    }

    final dati = jsonDecode(risposta.body) as Map<String, dynamic>;
    if(dati['status'] != 1) return null;

    final prodotto = dati['product'] as Map<String, dynamic>;
    final nutriments = (prodotto['nutriments'] as Map<String, dynamic>? ?? {});

    if(nutriments['energy-kcal_100g'] == null) return null;

    return Food(
      codiceBarre: barcode,
      nome: prodotto['product_name'] as String? ?? '',
      marca: _marcaDaTesto(prodotto['brands']),
      kcal100: _numero(nutriments['energy-kcal_100g']),
      carboidrati100: _numero(nutriments['carbohydrates_100g']),
      proteine100: _numero(nutriments['proteins_100g']),
      grassi100: _numero(nutriments['fat_100g'])
    );
  }

  /// dalla ricerca arriva lista tipo ["xx:de-cecco", "xx:DeCecco" ]
  String? _marcaDaLista(Object? valore){
    if(valore is List && valore.isNotEmpty){
      return valore.first.toString().split(':').last;
    }
    return null;
  }

  ///dal prodotto arrivare un tetso tipo "Ferrero, Mutella"
  String? _marcaDaTesto(Object? valore){
    if(valore is String && valore.isNotEmpty){
      return valore.split(',').first.trim();
    }
    return null;
  }

  double _numero(Object? valore){
    if(valore is num) return valore.toDouble();
    if(valore is String) return double.tryParse(valore) ?? 0;
    return 0;
  }



}