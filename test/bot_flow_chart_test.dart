import 'package:achadinhopro/core/theme.dart';
import 'package:achadinhopro/features/bots/bot_flow_chart.dart';
import 'package:achadinhopro/features/bots/bot_models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

void main() {
  final bot = BotDetail(fixture('bot_detail'));

  Widget host(Widget child, {double width = 360}) => MaterialApp(
        theme: ThemeData(extensions: const [AppColors.light]),
        home: Scaffold(
          body: Center(child: SizedBox(width: width, child: SingleChildScrollView(child: child))),
        ),
      );

  testWidgets('desenha os blocos, as lojas e as duas saídas', (tester) async {
    await tester.pumpWidget(host(BotFlowChart(
      chain: bot.flowChain,
      outputs: bot.flowOutputs,
      stores: [for (final s in bot.flowStores) FlowStore(s)],
      running: false,
      onOpen: (_) {},
    )));
    for (final b in [...bot.flowChain, ...bot.flowOutputs]) {
      expect(find.text(b.title), findsOneWidget, reason: b.title);
    }
    expect(find.text('envia para'), findsOneWidget);
    expect(bot.flowStores, isNotEmpty);
    // cada loja é uma bolinha com o logo da marca
    expect(find.byType(Tooltip), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('tocar em um bloco abre a etapa certa', (tester) async {
    await tester.binding.setSurfaceSize(const Size(400, 1600));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final opened = <String?>[];
    await tester.pumpWidget(host(BotFlowChart(
      chain: bot.flowChain,
      outputs: bot.flowOutputs,
      stores: const [],
      running: false,
      onOpen: opened.add,
    )));
    await tester.tap(find.text(bot.flowChain.first.title));
    expect(opened, [bot.flowChain.first.section]);
    await tester.tap(find.text(bot.flowOutputs.first.title));
    expect(opened.last, bot.flowOutputs.first.section);
  });

  testWidgets('rodando: anima sem estourar e cabe em tela estreita', (tester) async {
    await tester.pumpWidget(host(
      BotFlowChart(chain: bot.flowChain, outputs: bot.flowOutputs, stores: const [], running: true, onOpen: (_) {}),
      width: 300,
    ));
    await tester.pump(const Duration(milliseconds: 700));
    expect(tester.takeException(), isNull);
  });

  test('flowRunning segue a regra do site', () {
    expect(bot.flowRunning, isTrue); // ligado, nenhum bloco com "!", Telegram ok

    Map<String, dynamic> copy() => {
          ...bot.raw,
          'flow': {
            ...bot.flow,
            'chain': [for (final b in bot.flowChain) {...b.raw}],
          },
        };

    final off = copy()..['is_active'] = false;
    expect(BotDetail(off).flowRunning, isFalse);

    final warn = copy();
    ((warn['flow'] as Map)['chain'] as List)[1]['status'] = 'warn';
    expect(BotDetail(warn).flowRunning, isFalse);
  });
}
