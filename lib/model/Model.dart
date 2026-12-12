import 'package:kcalm/model/objects/DiaryEntry.dart';
import 'package:kcalm/model/objects/UserProfile.dart';
import 'package:kcalm/model/managers/DatabaseManager.dart';
import 'package:kcalm/model/managers/RestManager.dart';
import 'package:kcalm/model/objects/Food.dart';
import 'package:kcalm/model/objects/FoodSearchResult.dart';
import 'package:kcalm/model/objects/WeightEntry.dart';


class Model{ //SINGLETON
  Model._();

  static final Model instance = Model._();

  DatabaseManager _databaseManager = DatabaseManager();
  RestManager _restManager = RestManager();

  //nei test uso un db in memoria
  void usaDatabase(DatabaseManager databaseManager){
    _databaseManager = databaseManager;
  }

  //uso sempre nei test
  void usaRest(RestManager restManger){
    _restManager=restManger;
  }

  Future<void> creaProfilo(UserProfile profilo) => _databaseManager.creaProfilo(profilo);
  Future<UserProfile?> caricaProfilo() => _databaseManager.caricaProfilo();
  Future<void> aggiungiPesata(double peso) => _databaseManager.aggiungiPesata(peso);
  Future<void> aggiornaProfilo(UserProfile profilo) => _databaseManager.aggiornaProfilo(profilo);
  Future<int> aggiungiVoce(DiaryEntry voce) => _databaseManager.aggiungiVoce(voce);
  Future<List<DiaryEntry>> vociDelGiorno(DateTime giorno) => _databaseManager.vociDelGiorno(giorno);
  Future<List<FoodSearchResult>> cercaAlimenti(String testo) => _restManager.cercaAlimenti(testo);
  Future<Food?> foodDaBarCode(String barcode) => _restManager.foodDaBarCode(barcode);
  Future<List<WeightEntry>> pesate() => _databaseManager.pesate();
  Future<void> eliminaVoce(int id) => _databaseManager.eliminaVoce(id);
}