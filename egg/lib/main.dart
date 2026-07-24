import 'package:flutter/material.dart';

const cities = [
  'Bratislava',
  'Ljubljana',
  'Sarajevo',
  'Skopje',
  'Podgorica',
  'Chisinau',
  'Tbilisi',
  'Yerevan',
  'Bishkek',
  'Dushanbe',
  'Ashgabat',
  'Ulaanbaatar',
  'Bandar Seri Begawan',
  'Vientiane',
  'Naypyidaw',
  'Thimphu',
  'Male',
  'Colombo',
  'Lahore',
  'Karachi',
  'Surabaya',
  'Bandung',
  'Chiang Mai',
  'Da Nang',
  'Cebu',
  'Izmir',
  'Casablanca',
  'Marrakesh',
  'Alexandria',
  'Mombasa',
  'Dar es Salaam',
  'Kampala',
  'Accra',
  'Lagos',
  'Addis Ababa',
  'Luanda',
  'Maputo',
  'Gaborone',
  'Windhoek',
  'Antananarivo',
  'Guayaquil',
  'Medellin',
  'Valparaiso',
  'Cordoba',
  'Montevideo',
  'Asuncion',
  'La Paz',
  'Paramaribo',
  'Georgetown',
  'Belmopan',
];

const countries = [
  'スロバキア',
  'スロベニア',
  'ボスニア・ヘルツェゴビナ',
  '北マケドニア',
  'モンテネグロ',
  'モルドバ',
  'ジョージア',
  'アルメニア',
  'キルギス',
  'タジキスタン',
  'トルクメニスタン',
  'モンゴル',
  'ブルネイ',
  'ラオス',
  'ミャンマー',
  'ブータン',
  'モルディブ',
  'スリランカ',
  'パキスタン',
  'パキスタン',
  'インドネシア',
  'インドネシア',
  'タイ',
  'ベトナム',
  'フィリピン',
  'トルコ',
  'モロッコ',
  'モロッコ',
  'エジプト',
  'ケニア',
  'タンザニア',
  'ウガンダ',
  'ガーナ',
  'ナイジェリア',
  'エチオピア',
  'アンゴラ',
  'モザンビーク',
  'ボツワナ',
  'ナミビア',
  'マダガスカル',
  'エクアドル',
  'コロンビア',
  'チリ',
  'アルゼンチン',
  'ウルグアイ',
  'パラグアイ',
  'ボリビア',
  'スリナム',
  'ガイアナ',
  'ベリーズ',
];

String egg(int level) =>
    level >= 4
        ? '🦅'
        : level >= 3
            ? '🐔'
            : level >= 2
                ? '🐥'
                : level >= 1
                    ? '🐣'
                    : '🥚';

void main() {
  final step = ValueNotifier(0);

  runApp(
    MaterialApp(
      home: ValueListenableBuilder(
        valueListenable: step,
        builder: (context, count, _) {
          final isQuestion = count.isEven;
          final index = (count ~/ 2) % cities.length;
          final level = (count ~/ 2) ~/ cities.length;

          return Scaffold(
            appBar: AppBar(
              title: Text('${egg(level)} 都市・国クイズ　${level + 1}巡目'),
            ),
            backgroundColor:
                isQuestion ? Colors.white : Colors.yellow[100],
            body: InkWell(
              onTap: () => step.value++,
              child: Center(
                child: Text(
                  isQuestion
                      ? 'Q: ${cities[index]}'
                      : 'A: ${countries[index]}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 52),
                ),
              ),
            ),
          );
        },
      ),
    ),
  );
}