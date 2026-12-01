import '../../core/api/api_client.dart';
import '../api_repository.dart';
import '../models/sales.dart';

/// Bot de vendas e catálogo — api/v1_sales.py.
extension SalesApi on ApiRepository {
  // ------------------------------------------------------------------ bot de vendas
  Future<SalesBot> salesBot() => client.get('/sales-bot', (d) => SalesBot.fromJson(asMap(d)));

  Future<(String, SalesBot)> salesBotSetToken(String token) => client.post('/sales-bot/token',
      (d) => ('${asMap(d)['message'] ?? 'Salvo.'}', SalesBot.fromJson(asMap(asMap(d)['sales_bot']))),
      body: {'token': token.trim()});

  Future<(String, SalesBot)> salesBotRemoveToken() => client.deleteWith('/sales-bot/token',
      (d) => ('${asMap(d)['message'] ?? 'Desconectado.'}', SalesBot.fromJson(asMap(asMap(d)['sales_bot']))));

  Future<(String, SalesBot)> salesBotPayments({String? accessToken, String? webhookSecret, String? support}) => client.put(
      '/sales-bot/payments',
      (d) => ('${asMap(d)['message'] ?? 'Salvo.'}', SalesBot.fromJson(asMap(asMap(d)['sales_bot']))),
      body: {
        if (accessToken != null && accessToken.isNotEmpty) 'mp_access_token': accessToken.trim(),
        if (webhookSecret != null && webhookSecret.isNotEmpty) 'mp_webhook_secret': webhookSecret.trim(),
        'support': ?support,
      });

  // ------------------------------------------------------------------ conteúdos
  Future<({bool canEdit, List<Product> items})> products() => client.get('/products', (d) {
        final m = asMap(d);
        return (canEdit: m['can_edit'] == true, items: (m['items'] as List).map((e) => Product.fromJson(asMap(e))).toList());
      });

  Future<ProductForm> productForm() => client.get('/products/form', (d) => ProductForm.fromJson(asMap(d)));

  Future<Product> saveProduct(int? id, Map<String, Object?> body) => id == null
      ? client.post('/products', (d) => Product.fromJson(asMap(asMap(d)['product'])), body: body)
      : client.put('/products/$id', (d) => Product.fromJson(asMap(asMap(d)['product'])), body: body);

  Future<bool> toggleProduct(int id) => client.post('/products/$id/toggle', (d) => asMap(d)['is_active'] == true);

  // ------------------------------------------------------------------ planos do bot
  Future<({bool canEdit, List<SalesPlan> items, String? note})> salesPlans() => client.get('/sales-plans', (d) {
        final m = asMap(d);
        return (
          canEdit: m['can_edit'] == true,
          items: (m['items'] as List).map((e) => SalesPlan.fromJson(asMap(e))).toList(),
          note: m['note'] as String?,
        );
      });

  Future<SalesPlanForm> salesPlanForm() => client.get('/sales-plans/form', (d) => SalesPlanForm.fromJson(asMap(d)));

  Future<SalesPlan> saveSalesPlan(int? id, Map<String, Object?> body) => id == null
      ? client.post('/sales-plans', (d) => SalesPlan.fromJson(asMap(asMap(d)['plan'])), body: body)
      : client.put('/sales-plans/$id', (d) => SalesPlan.fromJson(asMap(asMap(d)['plan'])), body: body);

  Future<bool> toggleSalesPlan(int id) => client.post('/sales-plans/$id/toggle', (d) => asMap(d)['is_active'] == true);

  // ------------------------------------------------------------------ categorias
  Future<({bool canEdit, List<Category> items})> categories() => client.get('/categories', (d) {
        final m = asMap(d);
        return (canEdit: m['can_edit'] == true, items: (m['items'] as List).map((e) => Category.fromJson(asMap(e))).toList());
      });

  Future<Category> saveCategory(int? id, Map<String, Object?> body) => id == null
      ? client.post('/categories', (d) => Category.fromJson(asMap(asMap(d)['category'])), body: body)
      : client.put('/categories/$id', (d) => Category.fromJson(asMap(asMap(d)['category'])), body: body);

  Future<bool> toggleCategory(int id) => client.post('/categories/$id/toggle', (d) => asMap(d)['is_active'] == true);

  // ------------------------------------------------------------------ cupons
  Future<({bool canEdit, List<Coupon> items, String? linkTemplate})> coupons() => client.get('/coupons', (d) {
        final m = asMap(d);
        return (
          canEdit: m['can_edit'] == true,
          items: (m['items'] as List).map((e) => Coupon.fromJson(asMap(e))).toList(),
          linkTemplate: m['link_template'] as String?,
        );
      });

  Future<CouponForm> couponForm() => client.get('/coupons/form', (d) => CouponForm.fromJson(asMap(d)));

  Future<String> createCoupon(Map<String, Object?> body) =>
      client.post('/coupons', (d) => '${asMap(d)['message'] ?? 'Cupom criado.'}', body: body);

  Future<String> toggleCoupon(int id) => client.post('/coupons/$id/toggle', (d) => '${asMap(d)['message'] ?? 'Pronto.'}');

  // ------------------------------------------------------------------ pedidos, transações, assinaturas
  Future<Paged<SalesOrder>> orders({String? status, int page = 1}) => client.get('/orders',
      (d) => Paged.fromJson(asMap(d), SalesOrder.fromJson), query: {'page': page, if (status != null && status.isNotEmpty) 'status': status});

  Future<SalesOrder> order(int id) => client.get('/orders/$id', (d) => SalesOrder.fromJson(asMap(asMap(d)['order'])));

  Future<Paged<Payment>> payments({String? status, int page = 1}) => client.get('/payments',
      (d) => Paged.fromJson(asMap(d), Payment.fromJson), query: {'page': page, if (status != null && status.isNotEmpty) 'status': status});

  Future<Payment> payment(int id) => client.get('/payments/$id', (d) => Payment.fromJson(asMap(asMap(d)['payment'])));

  Future<Paged<Subscription>> subscriptions({String? status, int page = 1}) => client.get('/subscriptions',
      (d) => Paged.fromJson(asMap(d), Subscription.fromJson), query: {'page': page, if (status != null && status.isNotEmpty) 'status': status});

  Future<String> revokeSubscription(int id, {String? reason}) => client.post('/subscriptions/$id/revoke',
      (d) => '${asMap(d)['message'] ?? 'Acesso encerrado.'}', body: {if (reason != null && reason.trim().isNotEmpty) 'reason': reason.trim()});

  // ------------------------------------------------------------------ clientes e funil
  Future<Paged<Customer>> customers({String? q, bool active = false, int page = 1}) => client.get('/customers',
      (d) => Paged.fromJson(asMap(d), Customer.fromJson),
      query: {'page': page, if (q != null && q.trim().isNotEmpty) 'q': q.trim(), if (active) 'active': true});

  Future<CustomerDetail> customer(int id) => client.get('/customers/$id', (d) => CustomerDetail.fromJson(asMap(d)));

  Future<String> blockCustomer(int id, bool blocked) =>
      client.post('/customers/$id/block', (d) => '${asMap(d)['message'] ?? 'Pronto.'}', body: {'blocked': blocked});

  Future<String> anonymizeCustomer(int id) =>
      client.post('/customers/$id/anonymize', (d) => '${asMap(d)['message'] ?? 'Dados apagados.'}');

  Future<Funnel> salesFunnel(String period) =>
      client.get('/sales-funnel', (d) => Funnel.fromJson(asMap(d)), query: {'period': period});
}
