import 'package:flutter/material.dart';

void main(){
  final text = ValueNotifier('🥕Emoji Maker🥕\n\n');
  runApp(
    MaterialApp(
      home: Scaffold(
        body: KeyboardListener(
          focusNode: FocusNode(),
          autofocus: true,
          onKeyEvent: (event) {
            String key = event.character ?? '';
            text.value = text.value + key;
            text.value = text.value.replaceAll('carrot', '🥕')
                .replaceAll('car', '🚗')
                .replaceAll('🚗rot', '🥕')
                .replaceAll('cow', '🐮')
                .replaceAll('cake', '🍰')
                .replaceAll('corn', '🌽')
                .replaceAll('crab', '🦀')
                .replaceAll('camel', '🐫')
                .replaceAll('candy', '🍬')
                .replaceAll('curry', '🍛')
                .replaceAll('carrot', '🥕')
                .replaceAll('cheese', '🧀')
                .replaceAll('cherry', '🍒')
                .replaceAll('coffee', '☕')
                .replaceAll('cookie', '🍪')
                .replaceAll('chicken', '🐔')
                .replaceAll('coconut', '🥥')
                .replaceAll('cupcake', '🧁')
                .replaceAll('chipmunk', '🐿️')
                .replaceAll('cucumber', '🥒')
                .replaceAll('chocolate', '🍫')
                .replaceAll('crocodile', '🐊')c
                .replaceAll('🐱erpillar', '🐛')
                .replaceAll('cat', '🐱');
          },
          child: Center(
            child: ValueListenableBuilder(
              valueListenable: text,
              builder: (context, value, child) {
                return Text(value, style: TextStyle(fontSize: 48));
              },
            ),
          ),
        ),
      ),
    ),
  );
}