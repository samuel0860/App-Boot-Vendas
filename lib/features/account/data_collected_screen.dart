import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers.dart';
import '../../widgets/brand.dart';
import '../../widgets/cards.dart';

/// "Dados coletados": o mesmo que foi declarado na App Privacy (Apple) e na Segurança dos dados (Google Play).
class DataCollectedScreen extends ConsumerWidget {
  const DataCollectedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final legal = ref.watch(legalUrlsProvider);
    Widget item(IconData icon, String title, String text) => ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(icon),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
          subtitle: Text(text),
        );
    return Scaffold(
      appBar: AppBar(title: const Text('Dados coletados')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
        children: [
          SectionCard(
            title: 'O que coletamos',
            child: Column(children: [
              item(Icons.person_outline, 'Nome', 'Para identificar sua conta.'),
              item(Icons.mail_outline, 'E-mail', 'Para entrar no app e receber avisos da conta.'),
              item(Icons.phone_iphone, 'Telefone', 'Para contato sobre a conta.'),
              item(Icons.badge_outlined, 'CPF ou CNPJ', 'Para a nota fiscal. Fica criptografado e aparece mascarado.'),
            ]),
          ),
          const SizedBox(height: 16),
          const SectionCard(
            title: 'Para que usamos',
            child: Text('Só para manter a sua conta funcionando e emitir a nota fiscal. '
                'Os números de bots, ofertas e ganhos são os mesmos do site e ficam na sua conta.'),
          ),
          const SizedBox(height: 16),
          const SectionCard(
            title: 'O que não fazemos',
            child: Text('Não vendemos nem compartilhamos seus dados para publicidade. '
                'O app não usa rastreamento, câmera, localização ou contatos. '
                'A senha e o CPF/CNPJ não ficam guardados no aparelho.'),
          ),
          const SizedBox(height: 16),
          const SectionCard(
            title: 'Seus direitos',
            child: Text('Em Minha conta você pode baixar uma cópia dos seus dados, desconectar aparelhos e pedir a exclusão da conta.'),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () => openExternal(legal.privacy),
            icon: const Icon(Icons.open_in_new),
            label: const Text('Ler a Política de Privacidade'),
          ),
        ],
      ),
    );
  }
}
