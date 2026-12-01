import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/models/server_form.dart';

/// Guarda os valores de um formulário descrito pelo servidor.
class ServerFormController {
  ServerFormController(List<ServerField> fields) {
    reset(fields);
  }

  final Map<String, TextEditingController> text = {};
  final Map<String, Object?> other = {};
  late List<ServerField> fields;

  void reset(List<ServerField> newFields) {
    fields = newFields;
    for (final f in fields) {
      if (f.isSelect || f.isBool) {
        other[f.key] = f.isBool ? (f.value == true || f.value == 'true') : f.value?.toString();
      } else {
        // segredo nunca vem preenchido: vazio = manter o atual
        (text[f.key] ??= TextEditingController()).text = f.isSecret ? '' : f.textValue;
      }
    }
  }

  /// Só o que mudou (segredo vazio não é enviado).
  Map<String, Object?> changed() {
    final out = <String, Object?>{};
    for (final f in fields) {
      if (f.isSelect || f.isBool) {
        final v = other[f.key];
        final orig = f.isBool ? (f.value == true || f.value == 'true') : f.value?.toString();
        if (v != orig) out[f.key] = v;
      } else {
        final v = text[f.key]!.text.trim();
        if (f.isSecret) {
          if (v.isNotEmpty) out[f.key] = v;
        } else if (v != f.textValue) {
          out[f.key] = f.type == 'number' ? (num.tryParse(v.replaceAll(',', '.')) ?? v) : v;
        }
      }
    }
    return out;
  }

  void dispose() {
    for (final c in text.values) {
      c.dispose();
    }
  }
}

TextInputType _keyboard(ServerField f) => switch (f.keyboard ?? f.type) {
      'number' => const TextInputType.numberWithOptions(decimal: true),
      'url' => TextInputType.url,
      'email' => TextInputType.emailAddress,
      'phone' => TextInputType.phone,
      _ => f.isMultiline ? TextInputType.multiline : TextInputType.text,
    };

/// Desenha os campos (texto, segredo, link, número, lista, liga/desliga).
class ServerFormFields extends StatefulWidget {
  const ServerFormFields({super.key, required this.controller, this.enabled = true, this.errors = const {}});

  final ServerFormController controller;
  final bool enabled;

  /// Erro por campo (422 com errors[{field, message}]).
  final Map<String, String> errors;

  @override
  State<ServerFormFields> createState() => _ServerFormFieldsState();
}

class _ServerFormFieldsState extends State<ServerFormFields> {
  final _show = <String>{};

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final f in c.fields) ...[
          _field(context, c, f),
          const SizedBox(height: 12),
        ],
      ],
    );
  }

  Widget _field(BuildContext context, ServerFormController c, ServerField f) {
    final error = widget.errors[f.key];
    if (f.isBool) {
      return SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(f.label),
        subtitle: f.hint == null ? null : Text(f.hint!),
        value: c.other[f.key] == true,
        onChanged: widget.enabled ? (v) => setState(() => c.other[f.key] = v) : null,
      );
    }
    if (f.isSelect) {
      final current = c.other[f.key] as String?;
      final values = f.options.map((o) => o.value).toSet();
      return DropdownButtonFormField<String>(
        initialValue: values.contains(current) ? current : null,
        isExpanded: true,
        decoration: InputDecoration(labelText: f.label, helperText: f.hint, helperMaxLines: 3, errorText: error),
        items: [
          for (final o in f.options)
            DropdownMenuItem(value: o.value, child: Text(o.label, overflow: TextOverflow.ellipsis)),
        ],
        onChanged: widget.enabled ? (v) => setState(() => c.other[f.key] = v) : null,
      );
    }
    final secret = f.isSecret;
    final hidden = secret && !_show.contains(f.key);
    return TextFormField(
      controller: c.text[f.key],
      enabled: widget.enabled,
      obscureText: hidden,
      keyboardType: _keyboard(f),
      maxLines: f.isMultiline ? 5 : 1,
      minLines: f.isMultiline ? 3 : 1,
      inputFormatters: [if (f.maxLength != null) LengthLimitingTextInputFormatter(f.maxLength)],
      autocorrect: !secret && f.type != 'url',
      enableSuggestions: !secret,
      decoration: InputDecoration(
        labelText: f.label,
        hintText: secret && f.saved ? (f.mask != null ? 'Salvo (${f.mask}). Deixe vazio para manter' : 'Salvo. Deixe vazio para manter') : f.placeholder,
        helperText: f.hint,
        helperMaxLines: 3,
        errorText: error,
        suffixIcon: secret
            ? IconButton(
                tooltip: hidden ? 'Mostrar' : 'Esconder',
                icon: Icon(hidden ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                onPressed: () => setState(() => hidden ? _show.add(f.key) : _show.remove(f.key)),
              )
            : null,
      ),
    );
  }
}
