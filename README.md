# Kcalm

App Flutter per tenere traccia di calorie e peso, con un budget calorico che si adatta alla giornata: più passi fai, più spazio hai nel piatto.

Progetto per l'esame di **Ambienti di Programmazione e Programmazione Mobile**, Università della Calabria.

**Piattaforma: Android** (7.0 o successivo). La versione iOS non è configurata.

## Funzionalità

- **Budget calorico** calcolato con la formula di Mifflin-St Jeor in base a sesso, età, altezza, peso, attività e obiettivo.
- **Diario dei pasti** giorno per giorno, con calorie e macronutrienti. Una voce si elimina trascinandola, e si può annullare.
- **Ricerca degli alimenti** su Open Food Facts, per nome o con lo scanner del codice a barre.
- **Peso**: storico delle pesate e grafico con la linea dell'obiettivo.
- **Contapassi**: i passi oltre quelli già previsti dal livello di attività aumentano il budget del giorno.
- **Promemoria adattivi**: imparano a che ora registri di solito i pasti e saltano quelli già registrati.
- **Italiano e inglese**, tema chiaro e scuro in base alle impostazioni del telefono.

## Avvio

Servono Flutter 3.47 o successivo (Dart 3.13) e l'SDK Android 37.

```bash
git clone https://github.com/mavo-dve/Kcalm.git
cd Kcalm
flutter pub get
flutter run
```

Non servono chiavi API. I file generati (`*.g.dart`, `*.freezed.dart`) sono già nel repository; vanno rigenerati solo se si modificano i provider o gli oggetti del model:

```bash
dart run build_runner build
```

Il contapassi richiede un telefono vero, perché l'emulatore non ha il sensore dei passi.

### Permessi

| Permesso | A cosa serve |
|---|---|
| Internet | cercare gli alimenti |
| Fotocamera | leggere i codici a barre |
| Attività fisica | contare i passi |
| Notifiche | promemoria dei pasti |
| Avvio del telefono | riprogrammare i promemoria dopo un riavvio |

## Architettura

Il progetto segue il pattern MVC: l'interfaccia legge lo stato dai provider, i provider usano il `Model`, e il `Model` è l'unico punto di accesso ai manager.

```
UI  →  provider (Riverpod)  →  Model (singleton)  →  manager
```

```
lib/
├── UI/
│   ├── aspects/      colori e temi
│   ├── behaviors/    traduzioni
│   ├── pages/        pagine e primo avvio
│   └── widgets/      card, grafici, dialog e fogli
└── model/
    ├── managers/     database, API, notifiche, sensore dei passi
    ├── objects/      profilo, alimenti, voci del diario, pesate
    ├── providers/    stato dell'app
    ├── support/      calcoli e costanti
    └── Model.dart 
```

I dati restano sul telefono, in un database SQLite con cinque tabelle: `profilo`, `alimenti`, `diario`, `pesi` e `passi`.

### Come funzionano le parti che si adattano

- **Promemoria.** L'orario è la media delle registrazioni degli ultimi 14 giorni, più 30 minuti. Con meno di 3 registrazioni si parte da un orario fisso.
- **Passi.** Il sensore conta dall'accensione del telefono, quindi l'app salva l'ultima lettura e somma solo la differenza. Un riavvio non fa perdere i passi già contati.
- **Calorie bruciate.** Il livello di attività è già compreso nel budget, quindi contano solo i passi oltre una soglia, per non considerarli due volte.

## Librerie principali

| Libreria | Uso |
|---|---|
| `flutter_riverpod`, `riverpod_generator` | gestione dello stato |
| `freezed` | oggetti immutabili |
| `sqflite` | database locale |
| `http` | chiamate a Open Food Facts |
| `mobile_scanner` | codici a barre |
| `fl_chart` | grafico del peso |
| `flutter_local_notifications`, `timezone` | promemoria |
| `pedometer`, `permission_handler` | contapassi e permessi |

## Test

```bash
flutter test
```

I test coprono calcoli, database, API e provider. Il database è in memoria e le risposte di Open Food Facts sono simulate, quindi non servono né telefono né connessione.

## Limiti noti

- I passi fatti prima di aprire l'app per la prima volta nella giornata non vengono contati.
- Le calorie bruciate sono una stima media, non una misura.
- I promemoria possono arrivare con un ritardo fino a un'ora, scelta fatta per consumare meno batteria.
- I prodotti senza calorie su Open Food Facts non compaiono nella ricerca.

## Materiale di progetto

- [Prototipo dell'interfaccia](docs/Kcal%20App%20Prototype.pdf)
- [Schizzo iniziale del database](docs/img.png)

## Fonte dei dati

I dati sugli alimenti vengono da [Open Food Facts](https://it.openfoodfacts.org), pubblicati con licenza [ODbL](https://opendatacommons.org/licenses/odbl/1-0/).
