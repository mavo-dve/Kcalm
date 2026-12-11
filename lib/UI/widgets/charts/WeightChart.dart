import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:kcalm/model/objects/WeightEntry.dart';

class WeightChart extends StatelessWidget {
  final List<WeightEntry> pesate; //una per giorno
  final double pesoObiettivo;

  const WeightChart({
    super.key,
    required this.pesate,
    required this.pesoObiettivo
  });

  double _giornoDa(DateTime inizio, DateTime data) =>
      (data.difference(inizio).inHours/24).roundToDouble();

  @override
  Widget build(BuildContext context) {
    final colori = Theme.of(context).colorScheme;
    final stili = Theme.of(context).textTheme;
    final date = MaterialLocalizations.of(context);
    final inizio = pesate.first.data;

    final punti = [
      for(final pesata in pesate) FlSpot(_giornoDa(inizio, pesata.data), pesata.pesoKg)
    ];

    final pesi =[...pesate.map((p)=>p.pesoKg), pesoObiettivo];
    final minimo=pesi.reduce((a,b) => a<b ? a:b) -1;
    final massimo = pesi.reduce((a,b) => a>b ? a:b)+1;

    return SizedBox(
      height: 220,
      child: LineChart(
        LineChartData(
          minY: minimo.floorToDouble(),
          maxY: massimo.ceilToDouble(),
          gridData: const FlGridData(drawVerticalLine: false),
          borderData: FlBorderData(show:false),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false)
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false)
            ),
            leftTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: true, reservedSize: 36)
            ),
            bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 28,
                    getTitlesWidget: (val, meta){
                      //prima e ultima data
                      if(val != meta.min && val != meta.max) return const SizedBox.shrink();
                      final data = DateTime(inizio.year, inizio.month, inizio.day + val.toInt());
                      return Padding(
                        padding: const EdgeInsets.only(top:6),
                        child: Text(date.formatShortMonthDay(data), style: stili.bodySmall)
                      );
                    },
                )
            )
          ),
            // linea tratteggiata del peso obiettivo
            extraLinesData: ExtraLinesData(
              horizontalLines: [HorizontalLine(
                  y: pesoObiettivo,
                  color: colori.tertiary,
                  strokeWidth: 2,
                  dashArray: [6,4])
              ]
            ),
          lineBarsData: [
            LineChartBarData(
              spots: punti,
              isCurved: true,
              preventCurveOverShooting: true,
              color: colori.primary,
              barWidth: 3,
              dotData: const FlDotData(show: true),
              belowBarData: BarAreaData(show:true, color: colori.primary.withValues(alpha: 0.12))
            )
          ]
        )
      ),
    );


  }
}
