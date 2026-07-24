import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  const cursor = '👁️';
  final text = ValueNotifier(cursor);

  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('どーなつ日本語入力')),
        body: KeyboardListener(
          focusNode: FocusNode(),
          autofocus: true,
          onKeyEvent: (event) {
            if (event is! KeyDownEvent) return;

            final chars = text.value.characters.toList();
            final i = chars.indexOf(cursor);
            final k = event.logicalKey;

            if (k == LogicalKeyboardKey.backspace && i > 0) {
              chars.removeAt(i - 1);
            } else if (k == LogicalKeyboardKey.delete &&
                i < chars.length - 1) {
              chars.removeAt(i + 1);
            } else if (k == LogicalKeyboardKey.arrowLeft && i > 0) {
              chars[i] = chars[i - 1];
              chars[i - 1] = cursor;
            } else if (k == LogicalKeyboardKey.arrowRight &&
                i < chars.length - 1) {
              chars[i] = chars[i + 1];
              chars[i + 1] = cursor;
            } else if (k == LogicalKeyboardKey.arrowUp) {
              final j = chars.lastIndexOf('\n', i - 1);
              if (j >= 0) {
                chars.removeAt(i);
                chars.insert(j, cursor);
              }
            } else if (k == LogicalKeyboardKey.arrowDown) {
              final j = chars.indexOf('\n', i + 1);
              if (j >= 0) {
                chars.removeAt(i);
                chars.insert(j, cursor);
              }
            } else if (k == LogicalKeyboardKey.enter) {
              chars.insert(i, '\n');
            } else if (event.character != null) {
              chars.insert(i, event.character!);
            }

            text.value = kanji(romaji(chars.join()));
          },
          child: ValueListenableBuilder(
            valueListenable: text,
            builder: (context, value, child) {
              return Text(value, style: TextStyle(fontSize: 32));
            },
          ), // ValueListenableBuilder
        ), // KeyboardListener
      ), // Scaffold
    ), // MaterialApp
  );
}

String romaji(String s) {
  return s
      .replaceAll('kya', 'きゃ')
      .replaceAll('kyu', 'きゅ')
      .replaceAll('kyo', 'きょ')
      .replaceAll('gya', 'ぎゃ')
      .replaceAll('gyu', 'ぎゅ')
      .replaceAll('gyo', 'ぎょ')
      .replaceAll('sha', 'しゃ')
      .replaceAll('shu', 'しゅ')
      .replaceAll('sho', 'しょ')
      .replaceAll('sya', 'しゃ')
      .replaceAll('syu', 'しゅ')
      .replaceAll('syo', 'しょ')
      .replaceAll('ja', 'じゃ')
      .replaceAll('ju', 'じゅ')
      .replaceAll('jo', 'じょ')
      .replaceAll('jya', 'じゃ')
      .replaceAll('jyu', 'じゅ')
      .replaceAll('jyo', 'じょ')
      .replaceAll('cha', 'ちゃ')
      .replaceAll('chu', 'ちゅ')
      .replaceAll('cho', 'ちょ')
      .replaceAll('tya', 'ちゃ')
      .replaceAll('tyu', 'ちゅ')
      .replaceAll('tyo', 'ちょ')
      .replaceAll('nya', 'にゃ')
      .replaceAll('nyu', 'にゅ')
      .replaceAll('nyo', 'にょ')
      .replaceAll('hya', 'ひゃ')
      .replaceAll('hyu', 'ひゅ')
      .replaceAll('hyo', 'ひょ')
      .replaceAll('bya', 'びゃ')
      .replaceAll('byu', 'びゅ')
      .replaceAll('byo', 'びょ')
      .replaceAll('pya', 'ぴゃ')
      .replaceAll('pyu', 'ぴゅ')
      .replaceAll('pyo', 'ぴょ')
      .replaceAll('mya', 'みゃ')
      .replaceAll('myu', 'みゅ')
      .replaceAll('myo', 'みょ')
      .replaceAll('rya', 'りゃ')
      .replaceAll('ryu', 'りゅ')
      .replaceAll('ryo', 'りょ')
      .replaceAll('shi', 'し')
      .replaceAll('chi', 'ち')
      .replaceAll('tsu', 'つ')
      .replaceAll('fu', 'ふ')
      .replaceAll('xtsu', 'っ')
      .replaceAll('xtu', 'っ')
      .replaceAll('xya', 'ゃ')
      .replaceAll('xyu', 'ゅ')
      .replaceAll('xyo', 'ょ')
      .replaceAll('xa', 'ぁ')
      .replaceAll('xi', 'ぃ')
      .replaceAll('xu', 'ぅ')
      .replaceAll('xe', 'ぇ')
      .replaceAll('xo', 'ぉ')
      .replaceAll('kk', 'っk')
      .replaceAll('ss', 'っs')
      .replaceAll('tt', 'っt')
      .replaceAll('cc', 'っc')
      .replaceAll('pp', 'っp')
      .replaceAll('bb', 'っb')
      .replaceAll('dd', 'っd')
      .replaceAll('gg', 'っg')
      .replaceAll('nn', 'ん')
      .replaceAll('ka', 'か')
      .replaceAll('ki', 'き')
      .replaceAll('ku', 'く')
      .replaceAll('ke', 'け')
      .replaceAll('ko', 'こ')
      .replaceAll('ga', 'が')
      .replaceAll('gi', 'ぎ')
      .replaceAll('gu', 'ぐ')
      .replaceAll('ge', 'げ')
      .replaceAll('go', 'ご')
      .replaceAll('sa', 'さ')
      .replaceAll('si', 'し')
      .replaceAll('su', 'す')
      .replaceAll('se', 'せ')
      .replaceAll('so', 'そ')
      .replaceAll('za', 'ざ')
      .replaceAll('zi', 'じ')
      .replaceAll('ji', 'じ')
      .replaceAll('zu', 'ず')
      .replaceAll('ze', 'ぜ')
      .replaceAll('zo', 'ぞ')
      .replaceAll('ta', 'た')
      .replaceAll('ti', 'ち')
      .replaceAll('tu', 'つ')
      .replaceAll('te', 'て')
      .replaceAll('to', 'と')
      .replaceAll('da', 'だ')
      .replaceAll('di', 'ぢ')
      .replaceAll('du', 'づ')
      .replaceAll('de', 'で')
      .replaceAll('do', 'ど')
      .replaceAll('na', 'な')
      .replaceAll('ni', 'に')
      .replaceAll('nu', 'ぬ')
      .replaceAll('ne', 'ね')
      .replaceAll('no', 'の')
      .replaceAll('ha', 'は')
      .replaceAll('hi', 'ひ')
      .replaceAll('hu', 'ふ')
      .replaceAll('he', 'へ')
      .replaceAll('ho', 'ほ')
      .replaceAll('ba', 'ば')
      .replaceAll('bi', 'び')
      .replaceAll('bu', 'ぶ')
      .replaceAll('be', 'べ')
      .replaceAll('bo', 'ぼ')
      .replaceAll('pa', 'ぱ')
      .replaceAll('pi', 'ぴ')
      .replaceAll('pu', 'ぷ')
      .replaceAll('pe', 'ぺ')
      .replaceAll('po', 'ぽ')
      .replaceAll('ma', 'ま')
      .replaceAll('mi', 'み')
      .replaceAll('mu', 'む')
      .replaceAll('me', 'め')
      .replaceAll('mo', 'も')
      .replaceAll('ya', 'や')
      .replaceAll('yu', 'ゆ')
      .replaceAll('yo', 'よ')
      .replaceAll('ra', 'ら')
      .replaceAll('ri', 'り')
      .replaceAll('ru', 'る')
      .replaceAll('re', 'れ')
      .replaceAll('ro', 'ろ')
      .replaceAll('wa', 'わ')
      .replaceAll('wo', 'を')
      .replaceAll('a', 'あ')
      .replaceAll('i', 'い')
      .replaceAll('u', 'う')
      .replaceAll('e', 'え')
      .replaceAll('o', 'お');
}

String kanji(String s) {
  return s
      .replaceAll('はじめまして', '初めまして')
      .replaceAll('ぼく', '僕')
      .replaceAll('みやもと', '宮本')
      .replaceAll('みちる', '満')
      .replaceAll('なまえ', '名前')
      .replaceAll('がくせい', '学生')
      .replaceAll('かみやま', '神山')
      .replaceAll('こうせん', '高専')
      .replaceAll('べんきょう', '勉強')
      .replaceAll('きょうみ', '興味')
      .replaceAll('じんこうちのう', '人工知能')
      .replaceAll('で-たさいえんす', 'データサイエンス')
      .replaceAll('さいきん', '最近')
      .replaceAll('けんきゅう', '研究')
      .replaceAll('ものづくり', 'ものづくり')
      .replaceAll('しょうらい', '将来')
      .replaceAll('よろしくおねがいします', 'よろしくお願いします')
      .replaceAll('かかわる', '関わる')
      .replaceAll('しごと', '仕事');
}