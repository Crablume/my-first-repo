import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';

enum Role {
  leader,
  explorer,
  inventor,
  food,
  moodMaker,
  loneWolf,
}

class Choice {
  final String text;
  final Map<Role, int> points;

  const Choice(this.text, this.points);
}

class Question {
  final String text;
  final List<Choice> choices;

  const Question(this.text, this.choices);
}

const questions = [
  Question(
    'Q1: 無人島に漂着した。最初に何をする？',
    [
      Choice(
        '全員のけがや持ち物を確認する',
        {
          Role.leader: 2,
          Role.moodMaker: 1,
        },
      ),
      Choice(
        '島の周囲を歩いて地形を調べる',
        {
          Role.explorer: 2,
          Role.loneWolf: 1,
        },
      ),
      Choice(
        '漂着物から使えそうな物を集める',
        {
          Role.inventor: 2,
          Role.food: 1,
        },
      ),
      Choice(
        '飲み水や食料を確保する',
        {
          Role.food: 2,
          Role.leader: 1,
        },
      ),
    ],
  ),
  Question(
    'Q2: 森の中に暗い洞窟を見つけた。どうする？',
    [
      Choice(
        '仲間と相談して、入るか決める',
        {
          Role.leader: 2,
          Role.moodMaker: 1,
        },
      ),
      Choice(
        '危険を承知ですぐに調査する',
        {
          Role.explorer: 2,
          Role.loneWolf: 1,
        },
      ),
      Choice(
        'たいまつやロープを作ってから入る',
        {
          Role.inventor: 2,
          Role.explorer: 1,
        },
      ),
      Choice(
        '危険なので別の安全な場所を探す',
        {
          Role.food: 2,
          Role.loneWolf: 1,
        },
      ),
    ],
  ),
  Question(
    'Q3: 仲間同士で意見が対立した。どうする？',
    [
      Choice(
        '両方の話を聞き、関係を修復する',
        {
          Role.moodMaker: 2,
          Role.leader: 1,
        },
      ),
      Choice(
        '話し合いを待たず、自分で行動する',
        {
          Role.loneWolf: 2,
          Role.explorer: 1,
        },
      ),
      Choice(
        '目的を整理し、全員の役割を決める',
        {
          Role.leader: 2,
          Role.food: 1,
        },
      ),
      Choice(
        '両方の案を試せる方法を考える',
        {
          Role.inventor: 2,
          Role.moodMaker: 1,
        },
      ),
    ],
  ),
  Question(
    'Q4: 一つだけ持っていけるなら？',
    [
      Choice(
        'ナイフや工具',
        {
          Role.inventor: 2,
          Role.explorer: 1,
        },
      ),
      Choice(
        '水や非常食',
        {
          Role.food: 2,
          Role.leader: 1,
        },
      ),
      Choice(
        'トランプや楽器',
        {
          Role.moodMaker: 2,
          Role.food: 1,
        },
      ),
      Choice(
        '地図とコンパス',
        {
          Role.loneWolf: 2,
          Role.inventor: 1,
        },
      ),
    ],
  ),
  Question(
    'Q5: 大きな嵐が近づいている。どう動く？',
    [
      Choice(
        '全員に指示を出して避難準備を進める',
        {
          Role.leader: 2,
          Role.inventor: 1,
        },
      ),
      Choice(
        '安全な場所がないか島を調査する',
        {
          Role.explorer: 2,
          Role.loneWolf: 1,
        },
      ),
      Choice(
        '食料や水を安全な場所に移す',
        {
          Role.food: 2,
          Role.moodMaker: 1,
        },
      ),
      Choice(
        '不安になっている仲間を励ます',
        {
          Role.moodMaker: 2,
          Role.leader: 1,
        },
      ),
    ],
  ),
  Question(
    'Q6: 海岸に壊れたボートが流れ着いた。どうする？',
    [
      Choice(
        '部品を使って修理できないか考える',
        {
          Role.inventor: 2,
          Role.food: 1,
        },
      ),
      Choice(
        'ボートが流れてきた方向を調べる',
        {
          Role.explorer: 2,
          Role.leader: 1,
        },
      ),
      Choice(
        '必要な部品だけ取り、自分で保管する',
        {
          Role.loneWolf: 2,
          Role.inventor: 1,
        },
      ),
      Choice(
        'みんなを集めて使い道を相談する',
        {
          Role.moodMaker: 2,
          Role.leader: 1,
        },
      ),
    ],
  ),
  Question(
    'Q7: 食料が残り少なくなった。どうする？',
    [
      Choice(
        '食料を公平に分けるルールを決める',
        {
          Role.leader: 2,
          Role.moodMaker: 1,
        },
      ),
      Choice(
        '魚を捕るための道具を作る',
        {
          Role.inventor: 2,
          Role.explorer: 1,
        },
      ),
      Choice(
        '食べられる植物や魚を慎重に探す',
        {
          Role.food: 2,
          Role.loneWolf: 1,
        },
      ),
      Choice(
        '自分の分は自分で確保する',
        {
          Role.loneWolf: 2,
          Role.leader: 1,
        },
      ),
    ],
  ),
  Question(
    'Q8: 仲間がホームシックになっている。どうする？',
    [
      Choice(
        '今後の計画を説明して安心させる',
        {
          Role.leader: 2,
          Role.moodMaker: 1,
        },
      ),
      Choice(
        '一緒に島を探検して気分転換する',
        {
          Role.explorer: 2,
          Role.inventor: 1,
        },
      ),
      Choice(
        '生活を便利にする道具を作る',
        {
          Role.inventor: 2,
          Role.food: 1,
        },
      ),
      Choice(
        'おいしい食事を用意する',
        {
          Role.food: 2,
          Role.moodMaker: 1,
        },
      ),
    ],
  ),
  Question(
    'Q9: 遠くの海に船らしきものが見えた。どうする？',
    [
      Choice(
        '全員を集めて救難信号を送る',
        {
          Role.leader: 2,
          Role.food: 1,
        },
      ),
      Choice(
        '高い場所まで走って確認する',
        {
          Role.explorer: 2,
          Role.loneWolf: 1,
        },
      ),
      Choice(
        '火や鏡を使った信号装置を作る',
        {
          Role.inventor: 2,
          Role.moodMaker: 1,
        },
      ),
      Choice(
        '他の人を待たず、自分だけ海岸へ向かう',
        {
          Role.loneWolf: 2,
          Role.explorer: 1,
        },
      ),
    ],
  ),
  Question(
    'Q10: 無人島生活で最もつらいと思うことは？',
    [
      Choice(
        '仲間が落ち込んでしまうこと',
        {
          Role.moodMaker: 2,
          Role.leader: 1,
        },
      ),
      Choice(
        '食料や水がなくなること',
        {
          Role.food: 2,
          Role.inventor: 1,
        },
      ),
      Choice(
        '島のことが何も分からないこと',
        {
          Role.explorer: 2,
          Role.moodMaker: 1,
        },
      ),
      Choice(
        '他人に行動を制限されること',
        {
          Role.loneWolf: 2,
          Role.food: 1,
        },
      ),
    ],
  ),
];

const roleNames = {
  Role.leader: '👑 リーダー',
  Role.explorer: '🧭 探索者',
  Role.inventor: '🔧 発明家',
  Role.food: '🥥 食料調達係',
  Role.moodMaker: '🔥 ムードメーカー',
  Role.loneWolf: '🐺 一匹狼',
};

const roleDescriptions = {
  Role.leader: 'みんなをまとめ、無人島での行動を決める役割だ。',
  Role.explorer: '島を調査し、水場や脱出方法を探す役割だ。',
  Role.inventor: '漂着物を使い、必要な道具を作る役割だ。',
  Role.food: '食料や水を探し、生活を支える役割だ。',
  Role.moodMaker: '仲間を励まし、明るい雰囲気を作る役割だ。',
  Role.loneWolf: '自分の判断で行動し、一人でも生き残れるタイプだ。',
};

void main() {
  final step = ValueNotifier<int>(0);

  final scores = <Role, int>{
    Role.leader: 0,
    Role.explorer: 0,
    Role.inventor: 0,
    Role.food: 0,
    Role.moodMaker: 0,
    Role.loneWolf: 0,
  };

  void answer(Choice choice) {
    choice.points.forEach((role, point) {
      scores[role] = scores[role]! + point;
    });

    step.value++;
  }

  void restart() {
    for (final role in Role.values) {
      scores[role] = 0;
    }

    step.value = 0;
  }

  Role getResult() {
    Role result = Role.leader;

    for (final role in Role.values) {
      if (scores[role]! > scores[result]!) {
        result = role;
      }
    }

    return result;
  }

  runApp(
    DevicePreview(
      enabled: true,
      builder: (context) => MaterialApp(
        useInheritedMediaQuery: true,
        builder: DevicePreview.appBuilder,
        locale: DevicePreview.locale(context),
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.green,
          ),
        ),
        home: ValueListenableBuilder<int>(
          valueListenable: step,
          builder: (context, i, _) {
            final finished = i == questions.length;
            final result = getResult();

            return Scaffold(
              appBar: AppBar(
                title: const Text('🏝️ 無人島役割診断'),
              ),
              body: Center(
                child: finished
                    ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            roleNames[result]!,
                            style: const TextStyle(fontSize: 40),
                          ),
                          const SizedBox(height: 20),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 30),
                            child: Text(
                              roleDescriptions[result]!,
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 18),
                            ),
                          ),
                          const SizedBox(height: 20),
                          OutlinedButton.icon(
                            onPressed: restart,
                            icon: const Icon(Icons.refresh),
                            label: const Text('もう一度やり直す'),
                          ),
                        ],
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 25),
                            child: Text(
                              questions[i].text,
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 28),
                            ),
                          ),
                          const SizedBox(height: 20),
                          ...questions[i].choices.map(
                            (choice) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 5),
                              child: ElevatedButton(
                                onPressed: () => answer(choice),
                                child: Text(choice.text),
                              ),
                            ),
                          ),
                        ],
                      ),
              ),
            );
          },
        ),
      ),
    ),
  );
}