import 'package:achadinhopro/data/models/bots.dart';
import 'package:achadinhopro/features/home/onboarding.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

BotsResponse _bots(List<Map<String, dynamic>> items) =>
    BotsResponse.fromJson({'offers_module_online': true, 'items': items});

Map<String, dynamic> _bot(int id, List<bool> done) {
  final labels = [
    'Token do Telegram cadastrado',
    'Canal ou grupo do Telegram',
    'Loja ligada com a conta configurada',
    'Bot ligado',
  ];
  return {
    ...(fixture('bots')['items'] as List).first as Map<String, dynamic>,
    'id': id,
    'setup': {
      'done': done.where((d) => d).length,
      'required': 4,
      'steps': [
        for (var i = 0; i < 4; i++)
          {'label': labels[i], 'done': done[i], 'optional': false},
        {
          'label': 'WhatsApp conectado com grupos',
          'done': false,
          'optional': true,
        },
      ],
    },
  };
}

void main() {
  test('sem bot: primeiro passo é criar o bot', () {
    final p = buildOnboarding(_bots([]))!;
    expect(p.total, 5);
    expect(p.missing, 5);
    expect(p.next!.route, '/bots');
    expect(p.botId, isNull);
  });

  test(
    'bot do servidor de teste: falta 3 de 4, passos opcionais não contam',
    () {
      final p = buildOnboarding(BotsResponse.fromJson(fixture('bots')))!;
      expect(p.total, 4);
      expect(p.done, 1);
      expect(p.missing, 3);
      expect(
        p.steps.map((s) => s.label),
        isNot(contains('WhatsApp conectado com grupos')),
      );
    },
  );

  test('cada passo leva à tela certa', () {
    final p = buildOnboarding(
      _bots([
        _bot(7, [false, false, false, false]),
      ]),
    )!;
    expect(p.steps.map((s) => s.route).toList(), [
      '/bots/7?section=telegram',
      '/bots/7?section=telegram',
      '/stores',
      '/bots/7',
    ]);
    expect(p.next!.label, startsWith('Token'));
  });

  test('usa o bot mais adiantado', () {
    final p = buildOnboarding(
      _bots([
        _bot(1, [false, false, false, false]),
        _bot(2, [true, true, true, false]),
      ]),
    )!;
    expect(p.botId, 2);
    expect(p.missing, 1);
    expect(p.next!.label, 'Bot ligado');
  });

  test('some quando algum bot está pronto', () {
    expect(
      buildOnboarding(
        _bots([
          _bot(1, [true, true, true, true]),
          _bot(2, [false, false, false, false]),
        ]),
      ),
      isNull,
    );
  });

  test('bot sem checklist: não mostra nada', () {
    final b = _bot(1, [false, false, false, false]);
    b['setup'] = {'done': 0, 'required': 0, 'steps': <Object>[]};
    expect(buildOnboarding(_bots([b])), isNull);
  });
}
