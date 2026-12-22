import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:quiniplaya_app/main.dart';

void main() {
  testWidgets('GeneralDataBox muestra las 6 filas del nuevo formato en Jornada Normal', (WidgetTester tester) async {
    final datosNormal = <String, dynamic>{
      'tipoJornada': 'Normal',
      'numeroJornada': '031/2026',
      'fecha': '20/12/2026',
      'figurasBase': '5 simples - 7 dobles - 2 triples',
      'apuestasBaseDirectas': '1.152 (Amplitud del Filtro: 100%)',
      'apuestasBaseReducidas': '137 (18 boletos)',
      'indicesReduccionBase': '84,72% al 13 y 100% al 12',
      'totalApuestasBase': 137,
    };

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: GeneralDataBox(width: 720, height: 320, datos: datosNormal),
        ),
      ),
    );

    expect(find.text('Datos Generales Jornada en Curso'), findsOneWidget);
    expect(find.text('Número Jornada Actual'), findsOneWidget);
    expect(find.text('031/2026'), findsOneWidget);
    expect(find.text('Fecha Jornada Actual'), findsOneWidget);
    expect(find.text('20/12/2026'), findsOneWidget);
    expect(find.text('Figuras Utilizadas'), findsOneWidget);
    expect(find.text('5 simples - 7 dobles - 2 triples'), findsOneWidget);
    expect(find.text('Total Apuestas Directas'), findsOneWidget);
    expect(find.text('1.152 (Amplitud del Filtro: 100%)'), findsOneWidget);
    expect(find.text('Total Apuestas Reducidas'), findsOneWidget);
    expect(find.text('137 (18 boletos)'), findsOneWidget);
    expect(find.text('Índices de Reducción'), findsOneWidget);
    expect(find.text('84,72% al 13 y 100% al 12'), findsOneWidget);
    expect(find.text('Número de Boletos'), findsNothing);
  });

  testWidgets('GeneralDataBox y FallosDataBox muestran las 6 filas del nuevo formato en Jornada Escenario', (WidgetTester tester) async {
    final datosBase = <String, dynamic>{
      'tipoJornada': 'Fallos',
      'numeroJornada': '020/2026',
      'fecha': '08/11/2026',
      'figurasBase': '5 simples - 6 dobles - 3 triples',
      'apuestasBaseDirectas': '1.728 (19,75%)',
      'apuestasBaseReducidas': '107 de 130 (14 de 17 boletos)',
      'indicesReduccionBase': '66,67% al 13 y 100% al 12',
      'totalApuestasBase': 107,
    };

    final datosFallos = <String, dynamic>{
      'numeroVariantes': 4,
      'apuestasDirectasCubiertas': '8.748 (100%)',
      'totalFigurasGlobales': '5 simples - 2 dobles - 7 triples',
      'apuestasDirectasFallos': '7.020 (80,25%)',
      'apuestasReducidasFallos': '23 de 130 (3 de 17 boletos)',
      'indicesReduccionFallos': '11,67% al 13 y 77,08% al 12',
      'totalApuestasFallos': 23,
    };

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                GeneralDataBox(width: 720, height: 320, datos: datosBase),
                FallosDataBox(width: 720, height: 320, datos: datosFallos),
              ],
            ),
          ),
        ),
      ),
    );

    expect(find.text('Figuras Base Utilizadas'), findsOneWidget);
    expect(find.text('Apuestas Base Directas'), findsOneWidget);
    expect(find.text('1.728 (19,75%)'), findsOneWidget);
    expect(find.text('Apuestas Base Reducidas'), findsOneWidget);
    expect(find.text('107 de 130 (14 de 17 boletos)'), findsOneWidget);
    expect(find.text('66,67% al 13 y 100% al 12'), findsOneWidget);

    expect(find.text('Datos Adicionales Sistema de Fallos'), findsOneWidget);
    expect(find.text('Número de Variantes'), findsOneWidget);
    expect(find.text('4'), findsOneWidget);
    expect(find.text('Apuestas Directas Cubiertas'), findsOneWidget);
    expect(find.text('8.748 (100%)'), findsOneWidget);
    expect(find.text('Total Figuras Globales'), findsOneWidget);
    expect(find.text('5 simples - 2 dobles - 7 triples'), findsOneWidget);
    expect(find.text('Apuestas Directas Fallos'), findsOneWidget);
    expect(find.text('7.020 (80,25%)'), findsOneWidget);
    expect(find.text('Apuestas Reducidas Fallos'), findsOneWidget);
    expect(find.text('23 de 130 (3 de 17 boletos)'), findsOneWidget);
    expect(find.text('11,67% al 13 y 77,08% al 12'), findsOneWidget);
    expect(find.text('Índices de Reducción'), findsNWidgets(2));
    expect(find.text('Número de Boletos Base'), findsNothing);
    expect(find.text('Número de Boletos con Fallo'), findsNothing);
  });
}
