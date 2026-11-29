import 'package:flutter/material.dart';
import 'package:kcalm/UI/behaviors/AppLocalizations.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScannerPage extends StatefulWidget {
  const ScannerPage({super.key});

  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  //solo codici dei prodotti alimentari
  final _controller = MobileScannerController(
    formats: const [
      BarcodeFormat.ean13,
      BarcodeFormat.ean8,
      BarcodeFormat.upcA,
      BarcodeFormat.upcE
    ],
    detectionSpeed: DetectionSpeed.noDuplicates
  );
  bool _letto =false;

  void _rilevato(BarcodeCapture cattura){
    if(_letto) return; //evita 2 pop di fila
    final codice = cattura.barcodes.firstOrNull?.rawValue;
    if(codice == null) return;
    _letto = true;
    Navigator.pop(context, codice); // torna il codice a chi ha aperto la pagina
  }

  @override
  void dispose(){
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final testi = AppLocalizations.of(context);
    final colori = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(testi.translate('scan_barcode')),
        actions: [
          IconButton(
            icon: const Icon(Icons.flashlight_on_outlined),
            onPressed: () => _controller.toggleTorch(),
          )
        ],
      ),
      body: Stack(
        children: [
          MobileScanner(
            controller: _controller,
            onDetect: _rilevato,
          ),
          //il quandro deve inquadrate il codice
          Center(
            child: Container(
              width: 280,
              height: 160,
              decoration: BoxDecoration(
                border: Border.all(color: colori.primary, width: 3),
                borderRadius: BorderRadius.circular(16)
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Text(testi.translate('scan_hint')),
                )
              )
            ),
          ),
        ],
      ),
    );
  }
}
