import 'package:flutter/material.dart';

import 'brand.dart';

import '../core/theme.dart';

class SectionCard extends StatelessWidget {
  const SectionCard({
    super.key,
    this.title,
    this.trailing,
    required this.child,
    this.padding = const EdgeInsets.all(16),
  });

  final String? title;
  final Widget? trailing;
  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: padding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (title != null) ...[
              // Wrap (e não Row): com letra grande o selo do lado desce para a linha de baixo em vez de estourar.
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                runSpacing: 6,
                spacing: 8,
                children: [
                  Text(
                    title!,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  ?trailing,
                ],
              ),
              const SizedBox(height: 12),
            ],
            child,
          ],
        ),
      ),
    );
  }
}

/// Bloco colorido de número (tela Início).
class StatTile extends StatelessWidget {
  const StatTile({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    this.hint,
    this.brand,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final String? hint;

  /// Quando é do Telegram/WhatsApp, mostra o logo no lugar do ícone.
  final Brand? brand;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Color.alphaBlend(
          color.withValues(alpha: isDark ? .14 : .08),
          Theme.of(context).colorScheme.surface,
        ),
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        border: Border.all(color: color.withValues(alpha: .28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              brand != null
                  ? BrandIcon(brand!, size: 18)
                  : Icon(icon, size: 18, color: color),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
            ),
          ),
          if (hint != null)
            Text(
              hint!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 12, color: context.colors.muted),
            ),
        ],
      ),
    );
  }
}

/// Selo colorido (situação do bot, status da oferta...).
class Pill extends StatelessWidget {
  const Pill({super.key, required this.label, required this.color, this.icon});

  final String label;
  final Color color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .13),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w700,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Linha "rótulo .......... valor".
class KeyValueRow extends StatelessWidget {
  const KeyValueRow({
    super.key,
    required this.label,
    required this.value,
    this.valueColor,
    this.bold = false,
  });

  final String label;
  final String value;
  final Color? valueColor;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
                color: valueColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Barra de uso do plano ("X de 3 posts hoje").
class UsageBar extends StatelessWidget {
  const UsageBar({super.key, required this.value, this.danger = false});

  final double value;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return ClipRRect(
      borderRadius: BorderRadius.circular(999),
      child: LinearProgressIndicator(
        value: value,
        minHeight: 8,
        color: danger
            ? c.danger
            : (value >= .66 ? c.warn : Theme.of(context).colorScheme.primary),
      ),
    );
  }
}

enum TileTone { navy, lime, white, blue }

/// Cartão de número no estilo do site: fundo só da paleta (azul-escuro, limão, branco ou azul), número grande em Sora.
class PaletteTile extends StatelessWidget {
  const PaletteTile({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    required this.tone,
    this.hint,
    this.brand,
    this.onTap,
  });

  final String label;
  final String value;
  final IconData icon;
  final TileTone tone;
  final String? hint;
  final Brand? brand;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final (bg, fg, soft, chip, border) = switch (tone) {
      TileTone.navy => (AppTheme.azulEscuro, Colors.white, const Color(0xFFCDD6FF), const Color(0x29FFFFFF), const Color(0x38FFFFFF)),
      TileTone.lime => (AppTheme.limao, AppTheme.azulNoite, const Color(0xCC000B33), const Color(0x1F000B33), AppTheme.limao),
      TileTone.white => (Colors.white, AppTheme.azul, const Color(0xFF3D4A7A), const Color(0xFFE8EDFF), const Color(0xFFDDE3F7)),
      TileTone.blue => (AppTheme.azul, Colors.white, const Color(0xFFEAEEFF), const Color(0x29FFFFFF), const Color(0x66FFFFFF)),
    };
    final iconColor = tone == TileTone.navy ? AppTheme.limao : fg;
    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(18),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Ink(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(18), border: Border.all(color: border)),
          child: Stack(children: [
            Positioned(
              right: -26,
              top: -26,
              child: Container(
                width: 92,
                height: 92,
                decoration: BoxDecoration(shape: BoxShape.circle, color: fg.withValues(alpha: .08)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(children: [
                    Container(
                      width: 34,
                      height: 34,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: brand != null ? Colors.white : chip,
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: brand != null ? BrandIcon(brand!, size: 20) : Icon(icon, size: 19, color: iconColor),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(label, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: soft, height: 1.2)),
                    ),
                  ]),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(value, style: TextStyle(fontFamily: 'Sora', fontSize: 24, fontWeight: FontWeight.w800, letterSpacing: -.6, color: fg)),
                  ),
                  Text(hint ?? ' ', maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12, color: soft)),
                ],
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
