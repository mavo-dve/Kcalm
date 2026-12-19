import 'package:flutter_test/flutter_test.dart';
import 'package:kcalm/model/objects/Enums.dart';
import 'package:kcalm/model/support/StepCalculator.dart';

void main(){

  group('StepCalculator passiNuovi', (){

    test('la prima lettura in assoluto è solo il punto di partenza', (){
      expect(StepCalculator.passiNuovi(lettura: 8000, stessoGiorno: false), 0);
    });

    test('nello stesso giorno conta la differenza', (){
      expect(StepCalculator.passiNuovi(lettura: 8250, ultimaLettura: 8000, stessoGiorno: true), 250);
    });

    test('il giorno dopo si riparte da 0', (){
      expect(StepCalculator.passiNuovi(lettura: 12000, ultimaLettura: 8000, stessoGiorno: false), 0);
    });

    test('dopo un riavvio conta i passi dall accensione', (){
      expect(StepCalculator.passiNuovi(lettura: 120, ultimaLettura: 8000, stessoGiorno: true), 120);
    });
  });

  group('StepCalculator kcalBruciate', (){
    int kcal(int passi, ActivityLevel attivita) =>
        StepCalculator.kcalBruciate(passi: passi, pesoKg: 70, altezzaCm: 170, attivita: attivita);

    test('10000 passi da sedentario -> 247 kcal', (){
      // 10000 * 170 * 0.415 / 100000 = 7.055 km, * 70 * 0.5 = 246.9
      expect(kcal(10000, ActivityLevel.sedentario), 247);
    });

    test('i passi già inclusi nel livello di attività non contano', (){
      expect(kcal(7500, ActivityLevel.moderato), 0);
      expect(kcal(3000, ActivityLevel.leggermenteAttivo), 0);
    });

    test('contano solo i passi oltre la soglia', (){
      // 10000 - 5000 = 5000 passi, la metà di 246.9
      expect(kcal(10000, ActivityLevel.leggermenteAttivo), 123);
    });
  });
}
