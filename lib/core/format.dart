import 'package:decimal/decimal.dart';
import 'package:timezone/data/latest_10y.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

/// Formatação pt-BR: R$, datas `dd/MM`, fuso America/Sao_Paulo.
class Fmt {
  const Fmt._();

  static tz.Location? _sp;

  static void init() {
    if (_sp != null) return;
    tzdata.initializeTimeZones();
    _sp = tz.getLocation('America/Sao_Paulo');
  }

  static tz.Location get _loc {
    init();
    return _sp!;
  }

  /// R$ 1.234,56 — sem passar por double.
  static String money(Decimal? value, {String empty = '—'}) {
    if (value == null) return empty;
    final negative = value < Decimal.zero;
    final fixed = (negative ? -value : value).toStringAsFixed(2);
    final parts = fixed.split('.');
    final intPart = parts[0];
    final buf = StringBuffer();
    for (var i = 0; i < intPart.length; i++) {
      if (i > 0 && (intPart.length - i) % 3 == 0) buf.write('.');
      buf.write(intPart[i]);
    }
    return '${negative ? '-' : ''}R\$ $buf,${parts[1]}';
  }

  /// Preço de plano: "Grátis" quando zero, senão "R$ 49,00".
  static String planPrice(Decimal price) => price == Decimal.zero ? 'Grátis' : money(price);

  /// Só o número do preço do plano: "49" (ou "49,90" quando tem centavos).
  static String planPriceNumber(Decimal price) =>
      price.isInteger ? price.toBigInt().toString() : money(price).replaceFirst(RegExp(r'^R\$\s*'), '');

  static String planPricePerMonth(Decimal price) => price == Decimal.zero ? 'Grátis' : '${money(price)} por mês';

  static String integer(int? value, {String empty = '—'}) {
    if (value == null) return empty;
    final s = value.abs().toString();
    final buf = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
      buf.write(s[i]);
    }
    return '${value < 0 ? '-' : ''}$buf';
  }

  static tz.TZDateTime local(DateTime dt) => tz.TZDateTime.from(dt.isUtc ? dt : dt.toUtc(), _loc);

  static String _two(int n) => n.toString().padLeft(2, '0');

  /// Dia solto ("2026-11-30") → 30/11. Não muda de fuso.
  static String day(DateTime d) => '${_two(d.day)}/${_two(d.month)}';

  /// Data com hora (ISO com fuso) → 30/11 às 10:05, no horário de Brasília.
  static String dateTime(DateTime? dt, {String empty = '—'}) {
    if (dt == null) return empty;
    final l = local(dt);
    return '${_two(l.day)}/${_two(l.month)} às ${_two(l.hour)}:${_two(l.minute)}';
  }

  static String date(DateTime? dt, {String empty = '—'}) {
    if (dt == null) return empty;
    final l = local(dt);
    return '${_two(l.day)}/${_two(l.month)}/${l.year}';
  }

  /// "há 5 min", "há 2 h", "ontem"...
  static String ago(DateTime? dt, {DateTime? now}) {
    if (dt == null) return '—';
    final diff = (now ?? DateTime.now()).toUtc().difference(dt.toUtc());
    if (diff.inMinutes < 1) return 'agora';
    if (diff.inMinutes < 60) return 'há ${diff.inMinutes} min';
    if (diff.inHours < 24) return 'há ${diff.inHours} h';
    if (diff.inDays == 1) return 'ontem';
    return 'há ${diff.inDays} dias';
  }

  /// Texto do Telegram (HTML simples) → texto puro para a prévia.
  static String telegramHtmlToText(String html) {
    final noBr = html.replaceAll(RegExp(r'<br\s*/?>', caseSensitive: false), '\n');
    final noTags = noBr.replaceAll(RegExp(r'<[^>]+>'), '');
    return noTags
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&quot;', '"')
        .replaceAll('&#39;', "'")
        .replaceAll('&amp;', '&')
        .trim();
  }
}

/// Compara versões "1.2.10" > "1.2.9".
int compareVersions(String a, String b) {
  List<int> parse(String v) => v.split('+').first.split('.').map((p) => int.tryParse(p) ?? 0).toList();
  final pa = parse(a), pb = parse(b);
  for (var i = 0; i < 3; i++) {
    final x = i < pa.length ? pa[i] : 0, y = i < pb.length ? pb[i] : 0;
    if (x != y) return x.compareTo(y);
  }
  return 0;
}
