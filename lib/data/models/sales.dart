import 'package:decimal/decimal.dart';

import 'converters.dart';

// Bot de vendas e catálogo (api/v1_sales.py). Classes simples com fromJson manual.

Map<String, dynamic> _m(Object? v) => v is Map ? Map<String, dynamic>.from(v) : <String, dynamic>{};
Map<String, dynamic>? _mn(Object? v) => v is Map ? Map<String, dynamic>.from(v) : null;
List<Map<String, dynamic>> _l(Object? v) =>
    v is List ? v.whereType<Map>().map((e) => Map<String, dynamic>.from(e)).toList() : const [];
int _i(Object? v, [int d = 0]) => v is num ? v.toInt() : int.tryParse('${v ?? ''}') ?? d;
int? _in(Object? v) => v == null ? null : (v is num ? v.toInt() : int.tryParse('$v'));
String? _s(Object? v) => v?.toString();
String _sd(Object? v, [String d = '']) => v?.toString() ?? d;
bool _b(Object? v) => v == true;
DateTime? _d(Object? v) => v is String ? DateTime.tryParse(v) : null;
Decimal? _money(Object? v) => v == null ? null : parseMoney(v);

/// Item simples {id, name, is_active}.
class Ref {
  const Ref(this.id, this.name, {this.isActive = true});
  final int id;
  final String name;
  final bool isActive;

  static Ref? from(Object? v) {
    final m = _mn(v);
    return m == null ? null : Ref(_i(m['id']), _sd(m['name']), isActive: m['is_active'] != false);
  }

  static List<Ref> list(Object? v) => _l(v).map((e) => Ref.from(e)!).toList();
}

/// {value, label, description?, placeholder?}
class Choice {
  const Choice(this.value, this.label, {this.description, this.placeholder});
  final String value;
  final String label;
  final String? description;
  final String? placeholder;

  static List<Choice> list(Object? v) => _l(v)
      .map((e) => Choice(_sd(e['value']), _sd(e['label'], _sd(e['value'])),
          description: _s(e['description']), placeholder: _s(e['placeholder'])))
      .toList();
}

/// Lista paginada (50 por página).
class Paged<T> {
  const Paged({required this.page, required this.pages, required this.total, required this.items, this.statuses = const [], this.extra = const {}});
  final int page;
  final int pages;
  final int total;
  final List<T> items;
  final List<Choice> statuses;
  final Map<String, dynamic> extra;

  factory Paged.fromJson(Map<String, dynamic> j, T Function(Map<String, dynamic>) item) => Paged(
        page: _i(j['page'], 1),
        pages: _i(j['pages']),
        total: _i(j['total']),
        items: _l(j['items']).map(item).toList(),
        statuses: Choice.list(j['statuses']),
        extra: j,
      );
}

// --------------------------------------------------------------------------- bot de vendas
class SalesTile {
  const SalesTile(this.key, this.label, this.value, this.hint, this.tone);
  final String key, label, value;
  final String? hint;
  final String tone;
}

class SalesBot {
  const SalesBot({
    required this.allowed,
    required this.canEdit,
    this.planName,
    this.upgradeTitle,
    this.upgradeMessage,
    required this.online,
    required this.botConnected,
    this.botUsername,
    this.botLink,
    this.tokenMasked,
    required this.botFromEnv,
    required this.botCanRemove,
    required this.botStatus,
    this.botStatusHint,
    this.providerName,
    required this.paymentsConnected,
    this.accessTokenMasked,
    required this.testMode,
    required this.paymentsFromEnv,
    required this.webhookReady,
    this.webhookSecretMasked,
    this.webhookUrl,
    this.support,
    required this.tiles,
    required this.plansActive,
    required this.productsActive,
    required this.couponsActive,
  });

  final bool allowed, canEdit, online;
  final String? planName, upgradeTitle, upgradeMessage;
  final bool botConnected, botFromEnv, botCanRemove;
  final String? botUsername, botLink, tokenMasked, botStatusHint;

  /// online, starting ou missing
  final String botStatus;
  final String? providerName, accessTokenMasked, webhookSecretMasked, webhookUrl, support;
  final bool paymentsConnected, testMode, paymentsFromEnv, webhookReady;
  final List<SalesTile> tiles;
  final int plansActive, productsActive, couponsActive;

  factory SalesBot.fromJson(Map<String, dynamic> j) {
    final bot = _m(j['bot']);
    final pay = _m(j['payments']);
    final up = _mn(j['upgrade']);
    final cat = _m(j['catalog']);
    return SalesBot(
      allowed: j['allowed'] != false,
      canEdit: _b(j['can_edit']),
      planName: _s(_m(j['plan'])['name']),
      upgradeTitle: _s(up?['title']),
      upgradeMessage: _s(up?['message']),
      online: _b(j['online']),
      botConnected: _b(bot['connected']),
      botUsername: _s(bot['username']),
      botLink: _s(bot['link']),
      tokenMasked: _s(bot['token_masked']),
      botFromEnv: _b(bot['from_env']),
      botCanRemove: _b(bot['can_remove']),
      botStatus: _sd(bot['status'], 'missing'),
      botStatusHint: _s(bot['status_hint']),
      providerName: _s(pay['provider_name']),
      paymentsConnected: _b(pay['connected']),
      accessTokenMasked: _s(pay['access_token_masked']),
      testMode: _b(pay['test_mode']),
      paymentsFromEnv: _b(pay['from_env']),
      webhookReady: _b(pay['webhook_ready']),
      webhookSecretMasked: _s(pay['webhook_secret_masked']),
      webhookUrl: _s(pay['webhook_url']),
      support: _s(j['support']),
      tiles: [
        for (final t in _l(j['tiles']))
          SalesTile(_sd(t['key']), _sd(t['label']), _sd(t['value']), _s(t['hint']), _sd(t['tone'], 'indigo')),
      ],
      plansActive: _i(cat['plans_active']),
      productsActive: _i(cat['products_active']),
      couponsActive: _i(cat['coupons_active']),
    );
  }
}

// --------------------------------------------------------------------------- catálogo
class Product {
  const Product({
    required this.id,
    required this.name,
    this.slug,
    this.description,
    this.category,
    required this.contentType,
    this.contentTypeLabel,
    required this.sortOrder,
    required this.isActive,
    required this.plans,
    this.contentValue,
  });
  final int id;
  final String name;
  final String? slug, description, contentTypeLabel, contentValue;
  final Ref? category;
  final String contentType;
  final int sortOrder;
  final bool isActive;
  final List<Ref> plans;

  factory Product.fromJson(Map<String, dynamic> j) => Product(
        id: _i(j['id']),
        name: _sd(j['name']),
        slug: _s(j['slug']),
        description: _s(j['description']),
        category: Ref.from(j['category']),
        contentType: _sd(j['content_type'], 'text'),
        contentTypeLabel: _s(j['content_type_label']),
        sortOrder: _i(j['sort_order']),
        isActive: j['is_active'] != false,
        plans: Ref.list(j['plans']),
        contentValue: _s(j['content_value']),
      );
}

class ProductForm {
  const ProductForm({required this.contentTypes, required this.categories, required this.defaults, required this.limits});
  final List<Choice> contentTypes;
  final List<Ref> categories;
  final Map<String, dynamic> defaults;
  final Map<String, dynamic> limits;

  int? limit(String key) => _in(limits[key]);

  factory ProductForm.fromJson(Map<String, dynamic> j) => ProductForm(
        contentTypes: Choice.list(j['content_types']),
        categories: Ref.list(j['categories']),
        defaults: _m(j['defaults']),
        limits: _m(j['limits']),
      );
}

class SalesPlan {
  const SalesPlan({
    required this.id,
    required this.name,
    this.slug,
    this.description,
    required this.price,
    required this.accessType,
    this.accessTypeLabel,
    this.durationDays,
    this.durationLabel,
    required this.sortOrder,
    required this.isActive,
    required this.sold,
    required this.products,
  });
  final int id;
  final String name;
  final String? slug, description, accessTypeLabel, durationLabel;
  final Decimal price;
  final String accessType;
  final int? durationDays;
  final int sortOrder, sold;
  final bool isActive;
  final List<Ref> products;

  factory SalesPlan.fromJson(Map<String, dynamic> j) => SalesPlan(
        id: _i(j['id']),
        name: _sd(j['name']),
        slug: _s(j['slug']),
        description: _s(j['description']),
        price: _money(j['price']) ?? Decimal.zero,
        accessType: _sd(j['access_type'], 'one_time'),
        accessTypeLabel: _s(j['access_type_label']),
        durationDays: _in(j['duration_days']),
        durationLabel: _s(j['duration_label']),
        sortOrder: _i(j['sort_order']),
        isActive: j['is_active'] != false,
        sold: _i(j['sold']),
        products: Ref.list(j['products']),
      );
}

class SalesPlanForm {
  const SalesPlanForm({required this.accessTypes, required this.products, required this.defaults, required this.limits});
  final List<Choice> accessTypes;
  final List<({int id, String name, bool isActive, String? category})> products;
  final Map<String, dynamic> defaults;
  final Map<String, dynamic> limits;

  factory SalesPlanForm.fromJson(Map<String, dynamic> j) => SalesPlanForm(
        accessTypes: Choice.list(j['access_types']),
        products: [
          for (final p in _l(j['products']))
            (
              id: _i(p['id']),
              name: _sd(p['name']),
              isActive: p['is_active'] != false,
              category: p['category'] is Map ? _s(_m(p['category'])['name']) : _s(p['category']),
            ),
        ],
        defaults: _m(j['defaults']),
        limits: _m(j['limits']),
      );
}

class Category {
  const Category({required this.id, required this.name, this.description, required this.sortOrder, required this.isActive, required this.productsCount});
  final int id;
  final String name;
  final String? description;
  final int sortOrder, productsCount;
  final bool isActive;

  factory Category.fromJson(Map<String, dynamic> j) => Category(
        id: _i(j['id']),
        name: _sd(j['name']),
        description: _s(j['description']),
        sortOrder: _i(j['sort_order']),
        isActive: j['is_active'] != false,
        productsCount: _i(j['products_count']),
      );
}

class Coupon {
  const Coupon({
    required this.id,
    required this.code,
    required this.percentOff,
    this.plan,
    this.maxUses,
    required this.uses,
    required this.revenue,
    this.validUntil,
    this.validUntilDay,
    required this.isActive,
    this.link,
  });
  final int id;
  final String code;
  final int percentOff;
  final Ref? plan;
  final int? maxUses;
  final int uses;
  final Decimal revenue;
  final DateTime? validUntil;
  final String? validUntilDay, link;
  final bool isActive;

  factory Coupon.fromJson(Map<String, dynamic> j) => Coupon(
        id: _i(j['id']),
        code: _sd(j['code']),
        percentOff: _i(j['percent_off']),
        plan: Ref.from(j['plan']),
        maxUses: _in(j['max_uses']),
        uses: _i(j['uses']),
        revenue: _money(j['revenue']) ?? Decimal.zero,
        validUntil: _d(j['valid_until']),
        validUntilDay: _s(j['valid_until_day']),
        isActive: j['is_active'] != false,
        link: _s(j['link']),
      );
}

class CouponForm {
  const CouponForm({required this.plans, required this.rules});
  final List<({int id, String name, Decimal? price, bool isActive})> plans;
  final Map<String, dynamic> rules;

  int get percentMin => _i(rules['percent_min'], 1);
  int get percentMax => _i(rules['percent_max'], 90);
  int? get maxUsesMax => _in(rules['max_uses_max']);

  factory CouponForm.fromJson(Map<String, dynamic> j) => CouponForm(
        plans: [
          for (final p in _l(j['plans'])) (id: _i(p['id']), name: _sd(p['name']), price: _money(p['price']), isActive: p['is_active'] != false),
        ],
        rules: _m(j['rules']),
      );
}

// --------------------------------------------------------------------------- vendas
class Customer {
  const Customer({
    required this.id,
    required this.telegramId,
    this.username,
    this.displayName,
    this.languageCode,
    this.source,
    required this.isBlocked,
    this.createdAt,
    this.lastSeenAt,
  });
  final int id;
  final int? telegramId;
  final String? username, displayName, languageCode, source;
  final bool isBlocked;
  final DateTime? createdAt, lastSeenAt;

  String get title => displayName ?? (username != null ? '@$username' : 'ID $telegramId');

  factory Customer.fromJson(Map<String, dynamic> j) => Customer(
        id: _i(j['id']),
        telegramId: _in(j['telegram_id']),
        username: _s(j['username']),
        displayName: _s(j['display_name']),
        languageCode: _s(j['language_code']),
        source: _s(j['source']),
        isBlocked: _b(j['is_blocked']),
        createdAt: _d(j['created_at']),
        lastSeenAt: _d(j['last_seen_at']),
      );
}

class Payment {
  const Payment({
    required this.id,
    this.orderId,
    this.provider,
    this.providerPaymentId,
    this.method,
    required this.amount,
    required this.status,
    required this.statusLabel,
    required this.statusTone,
    this.statusDetail,
    this.validationError,
    this.createdAt,
    this.approvedAt,
    this.expiresAt,
    this.user,
    this.plan,
    this.pixQrCode,
    this.pixTicketUrl,
  });
  final int id;
  final int? orderId;
  final String? provider, providerPaymentId, method, statusDetail, validationError, pixQrCode, pixTicketUrl;
  final Decimal amount;
  final String status, statusLabel, statusTone;
  final DateTime? createdAt, approvedAt, expiresAt;
  final Customer? user;
  final Ref? plan;

  factory Payment.fromJson(Map<String, dynamic> j) => Payment(
        id: _i(j['id']),
        orderId: _in(j['order_id']),
        provider: _s(j['provider']),
        providerPaymentId: _s(j['provider_payment_id']),
        method: _s(j['method']),
        amount: _money(j['amount']) ?? Decimal.zero,
        status: _sd(j['status']),
        statusLabel: _sd(j['status_label'], _sd(j['status'])),
        statusTone: _sd(j['status_tone'], 'muted'),
        statusDetail: _s(j['status_detail']),
        validationError: _s(j['validation_error']),
        createdAt: _d(j['created_at']),
        approvedAt: _d(j['approved_at']),
        expiresAt: _d(j['expires_at']),
        user: _mn(j['user']) == null ? null : Customer.fromJson(_m(j['user'])),
        plan: Ref.from(j['plan']),
        pixQrCode: _s(j['pix_qr_code']),
        pixTicketUrl: _s(j['pix_ticket_url']),
      );
}

class Subscription {
  const Subscription({
    required this.id,
    this.plan,
    this.orderId,
    required this.status,
    required this.statusLabel,
    required this.statusTone,
    this.startsAt,
    this.expiresAt,
    required this.lifetime,
    this.revokedAt,
    this.revokeReason,
    required this.canRevoke,
    this.user,
  });
  final int id;
  final Ref? plan;
  final int? orderId;
  final String status, statusLabel, statusTone;
  final DateTime? startsAt, expiresAt, revokedAt;
  final bool lifetime, canRevoke;
  final String? revokeReason;
  final Customer? user;

  factory Subscription.fromJson(Map<String, dynamic> j) => Subscription(
        id: _i(j['id']),
        plan: Ref.from(j['plan']),
        orderId: _in(j['order_id']),
        status: _sd(j['status']),
        statusLabel: _sd(j['status_label'], _sd(j['status'])),
        statusTone: _sd(j['status_tone'], 'muted'),
        startsAt: _d(j['starts_at']),
        expiresAt: _d(j['expires_at']),
        lifetime: _b(j['lifetime']),
        revokedAt: _d(j['revoked_at']),
        revokeReason: _s(j['revoke_reason']),
        canRevoke: _b(j['can_revoke']),
        user: _mn(j['user']) == null ? null : Customer.fromJson(_m(j['user'])),
      );
}

class SalesOrder {
  const SalesOrder({
    required this.id,
    required this.code,
    this.plan,
    required this.amount,
    required this.status,
    required this.statusLabel,
    required this.statusTone,
    this.coupon,
    this.createdAt,
    this.expiresAt,
    this.paidAt,
    this.deliveredAt,
    this.delivery,
    required this.deliveryAttempts,
    this.deliveryError,
    this.user,
    this.payments = const [],
    this.subscription,
  });
  final int id;
  final String code;
  final Ref? plan;
  final Decimal amount;
  final String status, statusLabel, statusTone;
  final ({String code, int percentOff})? coupon;
  final DateTime? createdAt, expiresAt, paidAt, deliveredAt;

  /// delivered, waiting ou null
  final String? delivery;
  final int deliveryAttempts;
  final String? deliveryError;
  final Customer? user;
  final List<Payment> payments;
  final Subscription? subscription;

  factory SalesOrder.fromJson(Map<String, dynamic> j) {
    final c = _mn(j['coupon']);
    return SalesOrder(
      id: _i(j['id']),
      code: _sd(j['code'], '${j['id']}'),
      plan: Ref.from(j['plan']),
      amount: _money(j['amount']) ?? Decimal.zero,
      status: _sd(j['status']),
      statusLabel: _sd(j['status_label'], _sd(j['status'])),
      statusTone: _sd(j['status_tone'], 'muted'),
      coupon: c == null ? null : (code: _sd(c['code']), percentOff: _i(c['percent_off'])),
      createdAt: _d(j['created_at']),
      expiresAt: _d(j['expires_at']),
      paidAt: _d(j['paid_at']),
      deliveredAt: _d(j['delivered_at']),
      delivery: _s(j['delivery']),
      deliveryAttempts: _i(j['delivery_attempts']),
      deliveryError: _s(j['delivery_error']),
      user: _mn(j['user']) == null ? null : Customer.fromJson(_m(j['user'])),
      payments: _l(j['payments']).map(Payment.fromJson).toList(),
      subscription: _mn(j['subscription']) == null ? null : Subscription.fromJson(_m(j['subscription'])),
    );
  }
}

class CustomerDetail {
  const CustomerDetail({required this.customer, required this.canAnonymize, required this.subscriptions, required this.orders, required this.history});
  final Customer customer;
  final bool canAnonymize;
  final List<Subscription> subscriptions;
  final List<SalesOrder> orders;
  final List<({DateTime? at, String action, Map<String, dynamic> details})> history;

  factory CustomerDetail.fromJson(Map<String, dynamic> j) => CustomerDetail(
        customer: Customer.fromJson(_m(j['customer'])),
        canAnonymize: _b(j['can_anonymize']),
        subscriptions: _l(j['subscriptions']).map(Subscription.fromJson).toList(),
        orders: _l(j['orders']).map(SalesOrder.fromJson).toList(),
        history: [for (final h in _l(j['history'])) (at: _d(h['created_at']), action: _sd(h['action']), details: _m(h['details']))],
      );
}

class FunnelRow {
  const FunnelRow({
    required this.source,
    required this.users,
    required this.checkoutUsers,
    required this.checkoutRate,
    required this.buyers,
    required this.conversion,
    required this.ordersPaid,
    required this.revenue,
    required this.ticket,
  });
  final String source, checkoutRate, conversion;
  final int users, checkoutUsers, buyers, ordersPaid;
  final Decimal revenue, ticket;

  factory FunnelRow.fromJson(Map<String, dynamic> j) => FunnelRow(
        source: _sd(j['source'], '—'),
        users: _i(j['users']),
        checkoutUsers: _i(j['checkout_users']),
        checkoutRate: _sd(j['checkout_rate'], '0'),
        buyers: _i(j['buyers']),
        conversion: _sd(j['conversion'], '0'),
        ordersPaid: _i(j['orders_paid']),
        revenue: _money(j['revenue']) ?? Decimal.zero,
        ticket: _money(j['ticket']) ?? Decimal.zero,
      );
}

class Funnel {
  const Funnel({required this.period, required this.periods, required this.rows, this.total, this.botUsername, required this.linkExamples});
  final String period;
  final List<Choice> periods;
  final List<FunnelRow> rows;
  final FunnelRow? total;
  final String? botUsername;
  final List<({String label, String link})> linkExamples;

  factory Funnel.fromJson(Map<String, dynamic> j) => Funnel(
        period: _sd(j['period'], '30'),
        periods: Choice.list(j['periods']),
        rows: _l(j['rows']).map(FunnelRow.fromJson).toList(),
        total: _mn(j['total']) == null ? null : FunnelRow.fromJson(_m(j['total'])),
        botUsername: _s(j['bot_username']),
        linkExamples: [for (final l in _l(j['link_examples'])) (label: _sd(l['label']), link: _sd(l['link']))],
      );
}
