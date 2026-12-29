import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:kcalm/model/Model.dart';
import 'package:kcalm/model/managers/RestManager.dart';

void main(){

  group('Model REST', (){
    // client finto: se l'url è una ricerca risponde con hits, altrimenti con un prodotto
    setUp((){
      final client = MockClient((richiesta) async{
        if(richiesta.url.path.contains('search')){
          return http.Response(jsonEncode({
            'hits': [{'code': '8001250160416', 'product_name': 'Penne Rigate n.41', 'brands': ['xx:de-cecco'], 'nutriments': {'energy-kcal_100g': 350}}],
          }), 200);
        }
        return http.Response(jsonEncode({
          'status': 1,
          'product': {'product_name': 'Penne Rigate n.41', 'brands': 'De Cecco', 'nutriments': {'energy-kcal_100g': 359}},
        }), 200);
      });
      Model.instance.usaRest(RestManager(client: client));
    });

    test('cercaAlimenti passa dal RestManager scelto con usaRest', () async{
      final risultati = await Model.instance.cercaAlimenti('penne');

      expect(risultati.length, 1);
      expect(risultati.first.nome, 'Penne Rigate n.41');
    });

    test('foodDaBarCode restituisce l alimento del RestManager', () async{
      final alimento = await Model.instance.foodDaBarCode('8001250160416');

      expect(alimento?.marca, 'De Cecco');
      expect(alimento?.kcal100, closeTo(359, 0.01));
    });
  });

}
