import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Menu "Vendas": tudo do bot de vendas por PIX e do catálogo.
class SalesHubScreen extends StatelessWidget {
  const SalesHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Widget item(IconData icon, String title, String subtitle, String route) => ListTile(
          leading: Icon(icon),
          title: Text(title),
          subtitle: Text(subtitle),
          trailing: const Icon(Icons.chevron_right_rounded),
          onTap: () => context.push(route),
        );
    return Scaffold(
      appBar: AppBar(title: const Text('Vendas')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
        children: [
          Card(child: item(Icons.smart_toy_outlined, 'Bot de vendas', 'Token, Mercado Pago e situação', '/sales/bot')),
          const SizedBox(height: 16),
          Padding(padding: const EdgeInsets.only(left: 4, bottom: 8), child: Text('Catálogo', style: Theme.of(context).textTheme.labelLarge)),
          Card(
            child: Column(children: [
              item(Icons.workspace_premium_outlined, 'Planos', 'O que o cliente compra', '/sales/plans'),
              item(Icons.inventory_2_outlined, 'Conteúdos', 'O que o cliente recebe', '/sales/products'),
              item(Icons.folder_outlined, 'Categorias', 'Organização dos conteúdos', '/sales/categories'),
              item(Icons.confirmation_number_outlined, 'Cupons', 'Descontos e links', '/sales/coupons'),
            ]),
          ),
          const SizedBox(height: 16),
          Padding(padding: const EdgeInsets.only(left: 4, bottom: 8), child: Text('Vendas', style: Theme.of(context).textTheme.labelLarge)),
          Card(
            child: Column(children: [
              item(Icons.receipt_long_outlined, 'Pedidos', 'Compras feitas no bot', '/sales/orders'),
              item(Icons.pix_rounded, 'Transações', 'Pagamentos PIX', '/sales/payments'),
              item(Icons.verified_outlined, 'Assinaturas', 'Quem tem acesso agora', '/sales/subscriptions'),
              item(Icons.people_outline_rounded, 'Clientes', 'Quem iniciou o bot', '/sales/customers'),
              item(Icons.filter_alt_outlined, 'Funil por origem', 'De onde vêm as vendas', '/sales/funnel'),
            ]),
          ),
        ],
      ),
    );
  }
}
