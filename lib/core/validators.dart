/// Validações do cadastro. As mesmas regras do servidor (core/lgpd.py e admin/auth.py);
/// o servidor continua sendo quem decide: o app só evita mandar dado errado.
class Validators {
  const Validators._();

  static String digits(String? v) => (v ?? '').replaceAll(RegExp(r'\D'), '');

  static bool cpf(String value) {
    final n = digits(value);
    if (n.length != 11 || RegExp(r'^(\d)\1{10}$').hasMatch(n)) return false;
    for (final size in [9, 10]) {
      var total = 0;
      for (var i = 0; i < size; i++) {
        total += int.parse(n[i]) * (size + 1 - i);
      }
      if ((total * 10 % 11) % 10 != int.parse(n[size])) return false;
    }
    return true;
  }

  static bool cnpj(String value) {
    final n = digits(value);
    if (n.length != 14 || RegExp(r'^(\d)\1{13}$').hasMatch(n)) return false;
    const all = [6, 5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2];
    for (final size in [12, 13]) {
      final weights = all.sublist(13 - size);
      var total = 0;
      for (var i = 0; i < size; i++) {
        total += int.parse(n[i]) * weights[i];
      }
      final check = 11 - total % 11;
      if ((check >= 10 ? 0 : check) != int.parse(n[size])) return false;
    }
    return true;
  }

  static String? document(String? value) {
    final n = digits(value);
    if (n.isEmpty) return 'Digite seu CPF ou CNPJ.';
    if (n.length == 11 && cpf(n)) return null;
    if (n.length == 14 && cnpj(n)) return null;
    return 'CPF ou CNPJ inválido. Confira os números.';
  }

  static String? email(String? value) {
    final v = (value ?? '').trim();
    if (v.isEmpty) return 'Digite seu e-mail.';
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v)) return 'E-mail inválido.';
    return null;
  }

  static String? phone(String? value) {
    final n = digits(value);
    if (n.isEmpty) return 'Digite seu celular com DDD.';
    if (n.length < 10 || n.length > 13) return 'Celular inválido. Use DDD + número.';
    return null;
  }

  static String? name(String? value) =>
      (value ?? '').trim().length < 2 ? 'Digite seu nome.' : null;

  static String? password(String? value) {
    final v = value ?? '';
    if (v.length < 10) return 'A senha precisa ter pelo menos 10 caracteres.';
    if (RegExp(r'^\d+$').hasMatch(v) || RegExp(r'^[a-zA-ZÀ-ÿ]+$').hasMatch(v)) {
      return 'Misture letras e números.';
    }
    return null;
  }

  static String? required(String? value, String message) => (value ?? '').trim().isEmpty ? message : null;

  /// Máscara de CPF/CNPJ enquanto digita.
  static String maskDocument(String value) {
    final n = digits(value);
    if (n.length <= 11) {
      return _apply(n, '###.###.###-##');
    }
    return _apply(n.substring(0, n.length.clamp(0, 14)), '##.###.###/####-##');
  }

  /// Máscara de celular: (11) 91234-5678.
  static String maskPhone(String value) {
    final n = digits(value);
    if (n.length <= 10) return _apply(n, '(##) ####-####');
    return _apply(n.substring(0, n.length.clamp(0, 11)), '(##) #####-####');
  }

  static String _apply(String digits, String mask) {
    final buf = StringBuffer();
    var i = 0;
    for (final ch in mask.split('')) {
      if (i >= digits.length) break;
      if (ch == '#') {
        buf.write(digits[i++]);
      } else {
        buf.write(ch);
      }
    }
    return buf.toString();
  }
}
