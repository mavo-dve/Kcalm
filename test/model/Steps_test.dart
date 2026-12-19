import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kcalm/model/Model.dart';
import 'package:kcalm/model/managers/DatabaseManager.dart';
import 'package:kcalm/model/providers/SelectedDayProvider.dart';
import 'package:kcalm/model/providers/StepsProvider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main(){

  late DatabaseManager manager;

  // SQLite per il computer, nei test non c'è il telefono
  setUpAll((){
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  // db e preferenze vuoti per ogni test
  setUp((){
    SharedPreferences.setMockInitialValues({});
    manager = DatabaseManager(percorso: inMemoryDatabasePath);
    Model.instance.usaDatabase(manager);
  });

  tearDown(() async{
    await manager.chiudi();
  });

  group('Passi', (){
    final model = Model.instance;
    final lunedi = DateTime(2026, 12, 14, 9, 0);
    final martedi = DateTime(2026, 12, 15, 9, 0);

    test('un giorno senza letture ha 0 passi', () async{
      expect(await model.passiDelGiorno(lunedi), 0);
    });

    test('le letture dello stesso giorno si sommano', () async{
      await model.registraLettura(5000, lunedi);
      await model.registraLettura(5300, lunedi);
      await model.registraLettura(5400, lunedi);

      expect(await model.passiDelGiorno(lunedi), 400);
    });

    test('il giorno dopo riparte da 0 e ieri resta salvato', () async{
      await model.registraLettura(5000, lunedi);
      await model.registraLettura(5300, lunedi);
      await model.registraLettura(6000, martedi);
      await model.registraLettura(6050, martedi);

      expect(await model.passiDelGiorno(lunedi), 300);
      expect(await model.passiDelGiorno(martedi), 50);
    });

    test('un riavvio non fa perdere i passi già contati', () async{
      await model.registraLettura(5000, lunedi);
      await model.registraLettura(5300, lunedi);
      await model.registraLettura(40, lunedi);

      expect(await model.passiDelGiorno(lunedi), 340);
    });

    test('stepsProvider segue il giorno scelto nel diario', () async{
      final adesso = DateTime.now();
      await manager.aggiungiPassi(adesso, 1200);
      await manager.aggiungiPassi(DateTime(adesso.year, adesso.month, adesso.day - 1), 800);

      final container = ProviderContainer.test();
      expect(await container.read(stepsProvider.future), 1200);

      container.read(selectedDayProvider.notifier).giornoPrecedente();
      expect(await container.read(stepsProvider.future), 800);
    });
  });
}
