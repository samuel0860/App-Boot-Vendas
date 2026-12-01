import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// Ícone do app (etiqueta de preço sobre o degradê roxo).
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 72});

  final double size;

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(size * .22),
        child: Image.asset('assets/icon/icon.png', width: size, height: size, semanticLabel: 'Achadinho Pro'),
      );
}

/// Abre um link fora do app (navegador).
Future<void> openExternal(String url) async {
  final uri = Uri.tryParse(url);
  if (uri == null) return;
  await launchUrl(uri, mode: LaunchMode.externalApplication);
}

/// Caixa de aceite com os links dos Termos e da Política.
class TermsCheckbox extends StatelessWidget {
  const TermsCheckbox({super.key, required this.value, required this.onChanged, required this.termsUrl, required this.privacyUrl, this.error});

  final bool value;
  final ValueChanged<bool> onChanged;
  final String termsUrl;
  final String privacyUrl;
  final String? error;

  @override
  Widget build(BuildContext context) {
    final link = TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.w600, decoration: TextDecoration.underline);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Checkbox(value: value, onChanged: (v) => onChanged(v ?? false)),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Wrap(children: [
                const Text('Li e aceito os '),
                InkWell(onTap: () => openExternal(termsUrl), child: Text('Termos de Uso', style: link)),
                const Text(' e a '),
                InkWell(onTap: () => openExternal(privacyUrl), child: Text('Política de Privacidade', style: link)),
                const Text('.'),
              ]),
            ),
          ),
        ]),
        if (error != null)
          Padding(
            padding: const EdgeInsets.only(left: 12),
            child: Text(error!, style: TextStyle(color: Theme.of(context).colorScheme.error, fontSize: 12)),
          ),
      ],
    );
  }
}
