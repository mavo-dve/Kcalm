import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:kcalm/model/managers/RestManager.dart';
import 'package:kcalm/model/support/Constants.dart';

void main(){

  // risposte copiate dalla struttura vera di Open Food Facts
  final rispostaRicerca = {
    'hits': [
      {'code': '8001250160416', 'product_name': 'Penne Rigate n.41', 'brands': ['xx:de-cecco', 'xx:DeCecco'], 'nutriments': {'energy-kcal_100g': 350}},
      {'code': '8004348133682', 'product_name': 'Penne rigate', 'brands': ['xx:sigma'], 'nutriments': {'energy-kcal_100g': 350}},
      {'code': '2020037003858', 'product_name': 'Penne senza valori', 'nutriments': {}},
      {'code': '20626198', 'product_name': 'Mezze penne rigate', 'nutriments': {'energy-kcal_100g': 350}},
    ],
    'page': 1,
    'page_size': 20,
  };

  final rispostaNutella = {
    'code': '3017620422003',
    'status': 1,
    'status_verbose': 'product found',
    'product': {
      'code': '3017620422003',
      'product_name': 'Nutella',
      'brands': 'Ferrero, Nutella',
      'nutriments': {
        'energy-kcal_100g': 539,
        'carbohydrates_100g': 57.5,
        'proteins_100g': 6.3,
        'fat_100g': 30.9,
      },
    },
  };

  // client finto: niente internet, risponde sempre con il json passato
  RestManager managerCon(Object json, {int codice = 200}){
    final client = MockClient((richiesta) async => http.Response(jsonEncode(json), codice));
    return RestManager(client: client);
  }

  group('RestManager cercaAlimenti', (){
    test('la ricerca restituisce i risultati con nome e marca pulita', () async{
      final risultati = await managerCon(rispostaRicerca).cercaAlimenti('penne');

      expect(risultati.length, 3);
      expect(risultati.first.codiceBarre, '8001250160416');
      expect(risultati.first.nome, 'Penne Rigate n.41');
      expect(risultati.first.marca, 'de-cecco');
    });

    test('i prodotti senza kcal non compaiono nei risultati', () async{
      final risultati = await managerCon(rispostaRicerca).cercaAlimenti('penne');

      expect(risultati.any((r) => r.nome == 'Penne senza valori'), isFalse);
    });

    test('un risultato senza marca ha marca null', () async{
      final risultati = await managerCon(rispostaRicerca).cercaAlimenti('penne');

      expect(risultati.last.marca, isNull);
    });

    test('la richiesta ha User-Agent e parametri giusti', () async{
      late http.Request inviata;
      final client = MockClient((richiesta) async{
        inviata = richiesta;
        return http.Response(jsonEncode(rispostaRicerca), 200);
      });

      await RestManager(client: client).cercaAlimenti('penne integrali');

      expect(inviata.headers['User-Agent'], ConfigApi.userAgent);
      expect(inviata.url.queryParameters['q'], 'penne integrali');
      expect(inviata.url.queryParameters['langs'], 'it');
    });

    test('un errore del server lancia un eccezione', () async{
      final manager = managerCon({'error': 'troppe richieste'}, codice: 429);

      expect(manager.cercaAlimenti('penne'), throwsA(isA<Exception>()));
    });
  });

  group('RestManager foodDaBarCode', (){
    test('Nutella -> 539 kcal e macro per 100 g', () async{
      final alimento = await managerCon(rispostaNutella).foodDaBarCode('3017620422003');

      expect(alimento, isNotNull);
      expect(alimento?.nome, 'Nutella');
      expect(alimento?.marca, 'Ferrero');
      expect(alimento?.codiceBarre, '3017620422003');
      expect(alimento?.kcal100, closeTo(539, 0.01));
      expect(alimento?.carboidrati100, closeTo(57.5, 0.01));
      expect(alimento?.proteine100, closeTo(6.3, 0.01));
      expect(alimento?.grassi100, closeTo(30.9, 0.01));
    });

    test('la richiesta chiede solo i campi che servono', () async{
      late http.Request inviata;
      final client = MockClient((richiesta) async{
        inviata = richiesta;
        return http.Response(jsonEncode(rispostaNutella), 200);
      });

      await RestManager(client: client).foodDaBarCode('3017620422003');

      expect(inviata.url.path, endsWith('/3017620422003.json'));
      expect(inviata.url.queryParameters['fields'], 'code,product_name,brands,nutriments');
    });

    test('prodotto non trovato (status 0) -> null', () async{
      final manager = managerCon({'code': '8000000000017', 'status': 0, 'status_verbose': 'product not found'});

      expect(await manager.foodDaBarCode('8000000000017'), isNull);
    });

    test('un errore del server lancia un eccezione, 404 -> null', () async{
      expect(managerCon({}, codice: 429).foodDaBarCode('123'), throwsA(isA<Exception>()));
      expect(await managerCon({}, codice: 404).foodDaBarCode('123'), isNull);
    });

    test('prodotto senza kcal -> null', () async{
      final senzaKcal = {
        'status': 1,
        'product': {'product_name': 'Prodotto incompleto', 'nutriments': {'fat_100g': 3}},
      };

      expect(await managerCon(senzaKcal).foodDaBarCode('123'), isNull);
    });

    test('i valori mancanti diventano 0', () async{
      final soloKcal = {
        'status': 1,
        'product': {'product_name': 'Acqua tonica', 'nutriments': {'energy-kcal_100g': '38'}},
      };

      final alimento = await managerCon(soloKcal).foodDaBarCode('456');
      expect(alimento?.kcal100, closeTo(38, 0.01));
      expect(alimento?.proteine100, 0);
      expect(alimento?.marca, isNull);
    });
  });

}
