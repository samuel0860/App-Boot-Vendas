import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/theme.dart';
import 'bot_models.dart';
import 'bot_overview_tab.dart' show flowColor, flowIcon;

/// Loja que aparece como etiqueta dentro do bloco "Lojas" (vem de `flow.stores`).
class FlowStore {
  const FlowStore(this.raw);
  final Map<String, dynamic> raw;
  String get name => '${raw['name'] ?? ''}';
  String get short => '${raw['short'] ?? ''}';
  String get key => '${raw['key'] ?? ''}';
  bool get on => raw['on'] == true;
  bool get ready => raw['ready'] == true;
}

/// Fluxograma do bot: os mesmos blocos ligados do site (gatilho → lojas → filtros → horário → modelo)
/// e a divisão para Telegram e WhatsApp. Tocar em um bloco abre a configuração daquela etapa.
class BotFlowChart extends StatelessWidget {
  const BotFlowChart({
    super.key,
    required this.chain,
    required this.outputs,
    required this.stores,
    required this.running,
    required this.onOpen,
  });

  final List<FlowBlock> chain;
  final List<FlowBlock> outputs;
  final List<FlowStore> stores;

  /// Bot ligado e tudo pronto: os fios ficam animados.
  final bool running;
  final void Function(String? section) onOpen;

  @override
  Widget build(BuildContext context) {
    // Fundo preto, como no site: o tema de dentro é escuro, qualquer que seja o tema do app.
    final base = Theme.of(context);
    final theme = base.copyWith(
      cardColor: const Color(0xFF0B0D12),
      extensions: const [AppColors.flow],
      textTheme: base.textTheme.apply(bodyColor: Colors.white, displayColor: Colors.white),
      colorScheme: base.colorScheme.copyWith(
        primary: AppTheme.limao,
        onSurface: Colors.white,
      ),
    );
    return Theme(
      data: theme,
      child: DefaultTextStyle.merge(
        style: const TextStyle(color: Colors.white),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFF262A35)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: _chart(context),
          ),
        ),
      ),
    );
  }

  Widget _chart(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < chain.length; i++) ...[
          _FlowNode(
            block: chain[i],
            stores: chain[i].key == 'lojas' ? stores : const [],
            bolt: chain[i].key == 'gatilho',
            onTap: () => onOpen(chain[i].section),
          ),
          if (i < chain.length - 1) _Wire(active: running),
        ],
        if (outputs.isNotEmpty) ...[
          _Fork(count: outputs.length, active: running),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < outputs.length; i++) ...[
                  if (i > 0) const SizedBox(width: 8),
                  Expanded(
                    child: _FlowNode(
                      block: outputs[i],
                      compact: true,
                      onTap: () => onOpen(outputs[i].section),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _FlowNode extends StatelessWidget {
  const _FlowNode({
    required this.block,
    required this.onTap,
    this.stores = const [],
    this.bolt = false,
    this.compact = false,
  });

  final FlowBlock block;
  final VoidCallback onTap;
  final List<FlowStore> stores;
  final bool bolt;

  /// Blocos de saída (lado a lado): ícone em cima, texto embaixo.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final color = flowColor(context, block.status);
    final dim = block.status == 'off';
    final subtitle = block.subtitle;

    final icon = _IconBox(block: block, color: color, bolt: bolt);
    final text = Column(
      crossAxisAlignment: compact
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          block.title,
          textAlign: compact ? TextAlign.center : TextAlign.start,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 15,
            color: dim ? c.muted : null,
          ),
        ),
        if (subtitle != null && subtitle.isNotEmpty)
          Text(
            subtitle,
            textAlign: compact ? TextAlign.center : TextAlign.start,
            style: TextStyle(color: c.muted, fontSize: 12.5),
          ),
        if (block.hint != null)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              block.hint!,
              textAlign: compact ? TextAlign.center : TextAlign.start,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        if (stores.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [for (final s in stores) _StoreChip(store: s)],
            ),
          ),
      ],
    );

    return Semantics(
      button: true,
      label:
          '${block.title}${subtitle == null ? '' : ': $subtitle'}. Configurar',
      child: Material(
        color: Theme.of(context).cardColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: block.status == 'warn'
                ? color.withValues(alpha: .7)
                : c.border,
            width: block.status == 'warn' ? 1.5 : 1,
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: compact
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [icon, const SizedBox(height: 8), text],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      icon,
                      const SizedBox(width: 12),
                      Expanded(child: text),
                      Padding(
                        padding: const EdgeInsets.only(top: 14),
                        child: Icon(
                          Icons.chevron_right_rounded,
                          color: c.muted,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

/// Logo de verdade do Telegram / WhatsApp nos blocos de saída.
String? _brandAsset(FlowBlock b) => switch (b.key) {
  'telegram' => 'assets/brands/telegram.svg',
  'whatsapp' => 'assets/brands/whatsapp.svg',
  _ => null,
};

/// Quadradinho com o ícone da etapa, a bolinha de situação (ok, atenção, bloqueado) e o raio do gatilho.
class _IconBox extends StatelessWidget {
  const _IconBox({
    required this.block,
    required this.color,
    required this.bolt,
  });

  final FlowBlock block;
  final Color color;
  final bool bolt;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final badge = switch (block.status) {
      'ok' => Icons.check_rounded,
      'lock' => Icons.lock_rounded,
      'warn' => Icons.priority_high_rounded,
      _ => null,
    };
    return SizedBox(
      width: 52,
      height: 52,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: _brandAsset(block) != null
                    ? Colors.white
                    : color.withValues(alpha: .13),
                borderRadius: BorderRadius.circular(14),
              ),
              child: _brandAsset(block) != null
                  ? Padding(
                      padding: const EdgeInsets.all(10),
                      child: SvgPicture.asset(
                        _brandAsset(block)!,
                        semanticsLabel: block.title,
                      ),
                    )
                  : Icon(flowIcon(block.icon), color: color, size: 26),
            ),
          ),
          if (badge != null)
            Positioned(
              right: -5,
              bottom: -5,
              child: Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Theme.of(context).cardColor,
                    width: 2,
                  ),
                ),
                child: Icon(badge, size: 12, color: Colors.white),
              ),
            ),
          if (bolt)
            Positioned(
              left: -5,
              top: -5,
              child: Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: c.warn,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Theme.of(context).cardColor,
                    width: 2,
                  ),
                ),
                child: const Icon(
                  Icons.bolt_rounded,
                  size: 12,
                  color: Colors.white,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Logo de verdade de cada loja (Shopee, Mercado Livre, Amazon, TikTok) numa bolinha com a cor da marca.
class _StoreChip extends StatelessWidget {
  const _StoreChip({required this.store});

  final FlowStore store;

  static const _bg = {
    'shopee': Color(0xFFEE4D2D),
    'mercadolivre': Color(0xFFFFE600),
    'amazon': Color(0xFF232F3E),
    'tiktok': Color(0xFF000000),
  };

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final missing = store.on && !store.ready;
    final bg = _bg[store.key];
    return Tooltip(
      message: !store.on ? '${store.name} (desligada)' : (missing ? '${store.name}: falta conectar a conta' : store.name),
      child: Opacity(
        opacity: store.on ? 1 : .45,
        child: Container(
          width: 38,
          height: 38,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: bg ?? c.surface2,
            shape: BoxShape.circle,
            border: Border.all(color: missing ? c.warn : const Color(0xFF262A35), width: missing ? 2 : 1),
          ),
          child: bg == null
              ? Text(store.short, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Colors.white))
              : Padding(
                  padding: EdgeInsets.all(store.key == 'mercadolivre' ? 3 : 8),
                  child: SvgPicture.asset('assets/brands/${store.key}.svg', semanticsLabel: store.name),
                ),
        ),
      ),
    );
  }
}

/// Fio vertical com seta entre dois blocos. Rodando = pontinhos que descem.
class _Wire extends StatefulWidget {
  const _Wire({required this.active});

  final bool active;

  @override
  State<_Wire> createState() => _WireState();
}

class _WireState extends State<_Wire> with SingleTickerProviderStateMixin {
  late final AnimationController _ctl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );

  @override
  void initState() {
    super.initState();
    if (widget.active) _ctl.repeat();
  }

  @override
  void didUpdateWidget(covariant _Wire old) {
    super.didUpdateWidget(old);
    if (widget.active && !_ctl.isAnimating) {
      _ctl.repeat();
    } else if (!widget.active && _ctl.isAnimating) {
      _ctl.stop();
    }
  }

  @override
  void dispose() {
    _ctl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    return ExcludeSemantics(
      child: SizedBox(
        height: 30,
        width: double.infinity,
        child: AnimatedBuilder(
          animation: _ctl,
          builder: (_, _) => CustomPaint(
            painter: _WirePainter(
              line: widget.active ? c.ok.withValues(alpha: .55) : c.border,
              dot: widget.active && !reduce ? c.ok : null,
              t: _ctl.value,
            ),
          ),
        ),
      ),
    );
  }
}

class _WirePainter extends CustomPainter {
  _WirePainter({required this.line, required this.dot, required this.t});

  final Color line;
  final Color? dot;
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final x = size.width / 2;
    final paint = Paint()
      ..color = line
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(x, 0), Offset(x, size.height - 6), paint);
    final arrow = Path()
      ..moveTo(x - 5, size.height - 9)
      ..lineTo(x, size.height - 2)
      ..lineTo(x + 5, size.height - 9);
    canvas.drawPath(arrow, paint..style = PaintingStyle.stroke);
    if (dot != null) {
      canvas.drawCircle(
        Offset(x, (size.height - 6) * t),
        3.5,
        Paint()..color = dot!,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _WirePainter old) =>
      old.line != line || old.dot != dot || old.t != t;
}

/// Divisão do fio em dois ("envia para"), como no site.
class _Fork extends StatelessWidget {
  const _Fork({required this.count, required this.active});

  final int count;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return ExcludeSemantics(
      child: SizedBox(
        height: 52,
        width: double.infinity,
        child: Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: _ForkPainter(
                  color: active ? c.ok.withValues(alpha: .55) : c.border,
                  count: count,
                ),
              ),
            ),
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: c.surface2,
                  borderRadius: BorderRadius.circular(99),
                  border: Border.all(color: c.border),
                ),
                child: Text(
                  'envia para',
                  style: TextStyle(
                    fontSize: 11,
                    color: c.muted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ForkPainter extends CustomPainter {
  _ForkPainter({required this.color, required this.count});

  final Color color;
  final int count;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final mid = size.width / 2;
    // cada saída ocupa uma fatia igual da largura (mesma divisão do Row dos blocos)
    for (var i = 0; i < count; i++) {
      final x = size.width * (i + .5) / count;
      final path = Path()
        ..moveTo(mid, 0)
        ..cubicTo(
          mid,
          size.height * .5,
          x,
          size.height * .45,
          x,
          size.height - 6,
        );
      canvas.drawPath(path, paint);
      canvas.drawPath(
        Path()
          ..moveTo(x - 5, size.height - 9)
          ..lineTo(x, size.height - 2)
          ..lineTo(x + 5, size.height - 9),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ForkPainter old) =>
      old.color != color || old.count != count;
}
