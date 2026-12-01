import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/validators.dart';

/// Aplica uma máscara (celular, CPF/CNPJ) enquanto a pessoa digita.
class MaskFormatter extends TextInputFormatter {
  const MaskFormatter(this.mask);

  final String Function(String) mask;

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final text = mask(newValue.text);
    return TextEditingValue(text: text, selection: TextSelection.collapsed(offset: text.length));
  }
}

class PhoneField extends StatelessWidget {
  const PhoneField({super.key, required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) => TextFormField(
        controller: controller,
        keyboardType: TextInputType.phone,
        textInputAction: TextInputAction.next,
        autofillHints: const [AutofillHints.telephoneNumberNational],
        inputFormatters: [FilteringTextInputFormatter.digitsOnly, const MaskFormatter(Validators.maskPhone)],
        decoration: const InputDecoration(
            labelText: 'Celular (WhatsApp)', hintText: '(11) 91234-5678', prefixIcon: Icon(Icons.phone_iphone)),
        validator: Validators.phone,
      );
}

class DocumentField extends StatelessWidget {
  const DocumentField({super.key, required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) => TextFormField(
        controller: controller,
        keyboardType: TextInputType.number,
        textInputAction: TextInputAction.next,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly, const MaskFormatter(Validators.maskDocument)],
        decoration: const InputDecoration(
          labelText: 'CPF ou CNPJ',
          helperText: 'Usado só na nota fiscal. Fica protegido e não aparece para ninguém.',
          helperMaxLines: 2,
          prefixIcon: Icon(Icons.badge_outlined),
        ),
        validator: Validators.document,
      );
}

/// Lista de problemas devolvida pela API (`signup_invalid`).
class ErrorList extends StatelessWidget {
  const ErrorList({super.key, required this.errors});

  final List<String> errors;

  @override
  Widget build(BuildContext context) {
    if (errors.isEmpty) return const SizedBox.shrink();
    final scheme = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: scheme.error.withValues(alpha: .08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: scheme.error.withValues(alpha: .3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [for (final e in errors) Text('• $e', style: TextStyle(color: scheme.error))],
      ),
    );
  }
}
