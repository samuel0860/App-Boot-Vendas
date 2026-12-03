import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';

/// Ícone do app (etiqueta de preço sobre o degradê roxo).
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 72});

  final double size;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(size * .22),
    child: Image.asset(
      'assets/icon/icon.png',
      width: size,
      height: size,
      semanticLabel: 'Achadinho Pro',
    ),
  );
}

/// Logo de verdade do Telegram ou do WhatsApp (as mesmas do site).
enum Brand { telegram, whatsapp }

class BrandIcon extends StatelessWidget {
  const BrandIcon(this.brand, {super.key, this.size = 20});

  final Brand brand;
  final double size;

  @override
  Widget build(BuildContext context) => SvgPicture.asset(
    'assets/brands/${brand.name}.svg',
    width: size,
    height: size,
    semanticsLabel: brand == Brand.telegram ? 'Telegram' : 'WhatsApp',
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
  const TermsCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    required this.termsUrl,
    required this.privacyUrl,
    this.error,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final String termsUrl;
  final String privacyUrl;
  final String? error;

  @override
  Widget build(BuildContext context) {
    final link = TextStyle(
      color: Theme.of(context).colorScheme.primary,
      fontWeight: FontWeight.w600,
      decoration: TextDecoration.underline,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Checkbox(value: value, onChanged: (v) => onChanged(v ?? false)),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Wrap(
                  children: [
                    const Text('Li e aceito os '),
                    InkWell(
                      onTap: () => openExternal(termsUrl),
                      child: Text('Termos de Uso', style: link),
                    ),
                    const Text(' e a '),
                    InkWell(
                      onTap: () => openExternal(privacyUrl),
                      child: Text('Política de Privacidade', style: link),
                    ),
                    const Text('.'),
                  ],
                ),
              ),
            ),
          ],
        ),
        if (error != null)
          Padding(
            padding: const EdgeInsets.only(left: 12),
            child: Text(
              error!,
              style: TextStyle(
                color: Theme.of(context).colorScheme.error,
                fontSize: 12,
              ),
            ),
          ),
      ],
    );
  }
}

/// Fundo das telas de entrada: azul vivo com a grade quadriculada da landing page.
class AuthBackdrop extends StatelessWidget {
  const AuthBackdrop({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      const Positioned.fill(child: CustomPaint(painter: GridPainter())),
      child,
    ],
  );
}

class GridPainter extends CustomPainter {
  const GridPainter();


  @override
  void paint(Canvas canvas, Size size) {
    final line = Paint()
      ..color = const Color(0x14FFFFFF)
      ..strokeWidth = 1;
    for (double x = 0; x < size.width; x += 44) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), line);
    }
    for (double y = 0; y < size.height; y += 44) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), line);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
