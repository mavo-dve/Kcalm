///LIMITI PROFILO
class LimitiProfilo{
  LimitiProfilo._();

  static const int etaMin = 14;
  static const int etaMax = 90;
  static const double altezzaMin = 100;
  static const double altezzaMax = 250;
  static const double pesoMin = 30;
  static const double pesoMax = 300;
}

///DATABASE CONFIG
class ConfigDatabase {
  ConfigDatabase._();
  static const String nome = 'kcalm.db';
  static const int versione = 1;
}

/// API OPEN FOOD FACT
class ConfigApi{
  ConfigApi._();
  static const String urlRicerca ='https://search.openfoodfacts.org/search';
  static const String urlFood='https://world.openfoodfacts.org/api/v2/product';
  static const String userAgent = 'Kcalm/1.0 (https://github.com/mavo-dve/Kcalm)';
}
