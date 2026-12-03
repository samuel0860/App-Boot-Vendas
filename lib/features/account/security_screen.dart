import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../core/api/api_exception.dart';
import '../../core/format.dart';
import '../../core/providers.dart';
import '../../core/theme.dart';
import '../../core/validators.dart';
import '../../data/models/account_settings.dart';
import '../../data/repos/stores_repo.dart';
import '../../widgets/brand.dart';
import '../../widgets/cards.dart';
import '../../widgets/dialogs.dart';
import '../../widgets/states.dart';
import '../auth/signup_fields.dart';
import '../auth/social_auth.dart';

final accountSettingsProvider = FutureProvider.autoDispose<AccountSettings>(
  (ref) => ref.read(apiProvider).accountSettings(),
);

/// O resto de "Minha conta" do site: dados, senha, 2FA, Google, Telegram, alertas e acessos.
class SecurityScreen extends ConsumerWidget {
  const SecurityScreen({super.key});

  Future<void> _refresh(WidgetRef ref) async {
    ref.invalidate(accountSettingsProvider);
    await ref
        .read(accountSettingsProvider.future)
        .then((_) {}, onError: (_) {});
  }

  Future<void> _run(
    BuildContext context,
    WidgetRef ref,
    Future<String?> Function() call,
  ) async {
    try {
      final msg = await call();
      if (msg != null && context.mounted) showMessage(context, msg);
      ref.invalidate(accountSettingsProvider);
    } catch (e) {
      if (context.mounted) showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(accountSettingsProvider);
    final api = ref.read(apiProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Segurança e dados')),
      body: AsyncBody<AccountSettings>(
        value: value,
        onRefresh: () => _refresh(ref),
        skeleton: const SkeletonList(count: 4, itemHeight: 120),
        builder: (a) => [
          SectionCard(
            title: 'Dados da conta',
            trailing: a.data.canEdit
                ? TextButton(
                    onPressed: () => _editData(context, ref, a.data),
                    child: const Text('Corrigir'),
                  )
                : null,
            child: Column(
              children: [
                KeyValueRow(
                  label: 'Nome / razão social',
                  value: a.data.name ?? '—',
                ),
                KeyValueRow(label: 'E-mail', value: a.data.email ?? '—'),
                KeyValueRow(label: 'Celular', value: a.data.phone ?? '—'),
                KeyValueRow(
                  label: (a.data.documentKind ?? 'cpf').toUpperCase(),
                  value: a.data.document ?? '—',
                ),
                KeyValueRow(label: 'Usuário', value: a.user.username),
                if (a.user.role != null)
                  KeyValueRow(label: 'Perfil', value: a.user.role!),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.password_rounded),
                  title: const Text('Trocar senha'),
                  subtitle: const Text('Os outros aparelhos saem da conta'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => _changePassword(context, ref),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(
                    Icons.verified_user_outlined,
                    color: a.twoFactor.enabled ? context.colors.ok : null,
                  ),
                  title: const Text('Verificação em duas etapas'),
                  subtitle: Text(
                    a.twoFactor.enabled
                        ? 'Ligada: o login pede o código do autenticador'
                        : (a.twoFactor.recommended
                              ? 'Desligada. Recomendamos ligar.'
                              : 'Desligada'),
                  ),
                  trailing: Switch(
                    value: a.twoFactor.enabled,
                    onChanged: (on) => on
                        ? _enable2fa(context, ref)
                        : _disable2fa(context, ref),
                  ),
                ),
                if (a.google.available || a.google.linked) ...[
                  const Divider(height: 1),
                  ListTile(
                    leading: const Text(
                      'G',
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 20,
                        color: Color(0xFF4285F4),
                      ),
                    ),
                    title: const Text('Conta Google'),
                    subtitle: Text(
                      a.google.linked
                          ? 'Conectada: ${a.google.email ?? ''}'
                          : 'Entre com o Google sem senha',
                    ),
                    trailing: a.google.linked
                        ? TextButton(
                            onPressed: () async {
                              if (await confirm(
                                context,
                                title: 'Desconectar o Google?',
                                message: 'Depois, entre com e-mail e senha.',
                                confirmLabel: 'Desconectar',
                              )) {
                                if (context.mounted) {
                                  await _run(context, ref, api.unlinkGoogle);
                                }
                              }
                            },
                            child: const Text('Desconectar'),
                          )
                        : SocialAuth.googleAvailable
                        ? TextButton(
                            onPressed: () => _run(context, ref, () async {
                              try {
                                final cred = await SocialAuth.google();
                                return api.linkGoogle(cred.token);
                              } on SocialCancelled {
                                return null;
                              }
                            }),
                            child: const Text('Conectar'),
                          )
                        : null,
                  ),
                ],
                if (a.apple.linked) ...[
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.apple),
                    title: const Text('Apple'),
                    subtitle: Text(
                      'Conectada${a.apple.email != null ? ': ${a.apple.email}' : ''}',
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 12),
          _TelegramCard(info: a.telegram, onChanged: () => _refresh(ref)),
          if (a.alerts != null) ...[
            const SizedBox(height: 12),
            _AlertsCard(alerts: a.alerts!),
          ],
          if (a.user.isSuperuser) ...[
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: const Icon(Icons.group_outlined),
                title: const Text('Acessos da conta'),
                subtitle: const Text('Outras pessoas que entram no painel'),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => context.push('/admins'),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _editData(
    BuildContext context,
    WidgetRef ref,
    AccountData data,
  ) async {
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _EditDataSheet(data: data),
    );
    if (saved == true) ref.invalidate(accountSettingsProvider);
  }

  Future<void> _changePassword(BuildContext context, WidgetRef ref) async {
    final current = TextEditingController();
    final next = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Trocar senha'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: current,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Senha atual'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: next,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Nova senha',
                helperText: 'Pelo menos 10 caracteres, com letras e números.',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Trocar'),
          ),
        ],
      ),
    );
    final cur = current.text, nw = next.text;
    current.dispose();
    next.dispose();
    if (ok != true || !context.mounted) return;
    final problem = Validators.password(nw);
    if (problem != null) {
      showMessage(context, problem);
      return;
    }
    await _run(
      context,
      ref,
      () => ref.read(apiProvider).changePassword(current: cur, newPassword: nw),
    );
  }

  Future<void> _enable2fa(BuildContext context, WidgetRef ref) async {
    try {
      final setup = await ref.read(apiProvider).twoFactorSetup();
      if (!context.mounted) return;
      final done = await showModalBottomSheet<bool>(
        context: context,
        isScrollControlled: true,
        showDragHandle: true,
        builder: (_) => _TwoFactorSheet(setup: setup),
      );
      if (done == true) ref.invalidate(accountSettingsProvider);
    } catch (e) {
      if (context.mounted) showError(context, e);
    }
  }

  Future<void> _disable2fa(BuildContext context, WidgetRef ref) async {
    final password = TextEditingController();
    final code = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Desligar a verificação?'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Para confirmar, digite sua senha e o código do autenticador.',
            ),
            const SizedBox(height: 12),
            TextField(
              controller: password,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Senha'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: code,
              keyboardType: TextInputType.number,
              maxLength: 6,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(
                labelText: 'Código de 6 números',
                counterText: '',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Desligar'),
          ),
        ],
      ),
    );
    final p = password.text, c = code.text;
    password.dispose();
    code.dispose();
    if (ok != true || !context.mounted) return;
    await _run(
      context,
      ref,
      () => ref.read(apiProvider).twoFactorDisable(password: p, code: c),
    );
  }
}

class _EditDataSheet extends ConsumerStatefulWidget {
  const _EditDataSheet({required this.data});

  final AccountData data;

  @override
  ConsumerState<_EditDataSheet> createState() => _EditDataSheetState();
}

class _EditDataSheetState extends ConsumerState<_EditDataSheet> {
  late final _name = TextEditingController(text: widget.data.name ?? '');
  final _phone = TextEditingController();
  final _document = TextEditingController();
  bool _busy = false;
  Map<String, String> _errors = const {};

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _document.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final name = _name.text.trim();
    final phone = _phone.text.trim();
    final doc = Validators.digits(_document.text);
    if (doc.isNotEmpty && Validators.document(doc) != null) {
      setState(() => _errors = {'document': Validators.document(doc)!});
      return;
    }
    setState(() => _busy = true);
    try {
      await ref
          .read(apiProvider)
          .updateAccountData(
            name: name != (widget.data.name ?? '') && name.isNotEmpty
                ? name
                : null,
            phone: phone.isEmpty ? null : phone,
            document: doc.isEmpty ? null : doc,
          );
      if (mounted) Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (mounted) {
        setState(() => _errors = e.fieldErrors);
        showError(context, e);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        20 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Corrigir dados',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 4),
            const Text('Deixe vazio o que não quer mudar.'),
            const SizedBox(height: 16),
            TextField(
              controller: _name,
              decoration: InputDecoration(
                labelText: 'Nome / razão social',
                errorText: _errors['name'],
              ),
            ),
            const SizedBox(height: 12),
            PhoneField(controller: _phone),
            if (_errors['phone'] != null)
              Text(
                _errors['phone']!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            const SizedBox(height: 12),
            DocumentField(controller: _document),
            if (_errors['document'] != null)
              Text(
                _errors['document']!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _busy ? null : _save,
              child: const Text('Salvar'),
            ),
          ],
        ),
      ),
    );
  }
}

class _TwoFactorSheet extends ConsumerStatefulWidget {
  const _TwoFactorSheet({required this.setup});

  final TwoFactorSetup setup;

  @override
  ConsumerState<_TwoFactorSheet> createState() => _TwoFactorSheetState();
}

class _TwoFactorSheetState extends ConsumerState<_TwoFactorSheet> {
  final _code = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _confirm() async {
    setState(() => _busy = true);
    try {
      final msg = await ref
          .read(apiProvider)
          .twoFactorConfirm(widget.setup.setupToken, _code.text.trim());
      if (!mounted) return;
      showMessage(context, msg);
      Navigator.pop(context, true);
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.setup;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        20 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Ligar verificação em duas etapas',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            const Text(
              '1. Abra um aplicativo autenticador (Google Authenticator, Microsoft Authenticator, Authy).\n'
              '2. Leia o QR Code abaixo ou digite a chave.\n'
              '3. Digite o código de 6 números que aparece no aplicativo.',
            ),
            const SizedBox(height: 16),
            Center(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: QrImageView(
                  data: s.otpauthUri,
                  size: 200,
                  backgroundColor: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 12),
            SelectableText(
              s.secretFormatted ?? s.secret,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 16,
                letterSpacing: 1,
              ),
            ),
            TextButton.icon(
              onPressed: () {
                Clipboard.setData(ClipboardData(text: s.secret));
                showMessage(context, 'Chave copiada.');
              },
              icon: const Icon(Icons.copy_rounded, size: 18),
              label: const Text('Copiar chave'),
            ),
            if (s.expiresAt != null)
              Text(
                'Conclua até ${Fmt.dateTime(s.expiresAt)}.',
                textAlign: TextAlign.center,
                style: TextStyle(color: context.colors.muted, fontSize: 12),
              ),
            const SizedBox(height: 12),
            TextField(
              controller: _code,
              keyboardType: TextInputType.number,
              maxLength: 6,
              textAlign: TextAlign.center,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              style: const TextStyle(
                fontSize: 24,
                letterSpacing: 8,
                fontWeight: FontWeight.w700,
              ),
              decoration: const InputDecoration(
                counterText: '',
                hintText: '000000',
              ),
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: _busy ? null : _confirm,
              child: const Text('Confirmar e ligar'),
            ),
          ],
        ),
      ),
    );
  }
}

class _TelegramCard extends ConsumerWidget {
  const _TelegramCard({required this.info, required this.onChanged});

  final TelegramInfo info;
  final Future<void> Function() onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final code = info.linkCode;
    return SectionCard(
      title: 'Avisos no Telegram',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Receba os avisos da conta (vendas, problemas, resumo do dia) no seu Telegram.',
          ),
          const SizedBox(height: 8),
          for (final id in info.linkedIds)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const BrandIcon(Brand.telegram, size: 24),
              title: Text('ID $id'),
              trailing: info.canUnlink
                  ? TextButton(
                      onPressed: () async {
                        try {
                          await ref.read(apiProvider).telegramUnlink(id);
                          await onChanged();
                        } catch (e) {
                          if (context.mounted) showError(context, e);
                        }
                      },
                      child: const Text('Remover'),
                    )
                  : null,
            ),
          for (final id in info.envIds)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.lock_outline),
              title: Text('ID $id (fixo do servidor)'),
            ),
          if (code != null) ...[
            const SizedBox(height: 8),
            Text(
              'Abra ${info.botUsername != null ? '@${info.botUsername}' : 'o bot'} no Telegram e envie:',
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: SelectableText(
                    code.command,
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Copiar',
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: code.command));
                    showMessage(context, 'Comando copiado.');
                  },
                  icon: const Icon(Icons.copy_rounded),
                ),
              ],
            ),
            if (code.expiresAt != null)
              Text(
                'Vale até ${Fmt.dateTime(code.expiresAt)}. Depois de enviar, puxe a tela para atualizar.',
                style: TextStyle(color: context.colors.muted, fontSize: 12),
              ),
          ],
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: OutlinedButton.icon(
              onPressed: () async {
                try {
                  await ref.read(apiProvider).telegramLinkCode();
                  ref.invalidate(accountSettingsProvider);
                } catch (e) {
                  if (context.mounted) showError(context, e);
                }
              },
              icon: const Icon(Icons.add_link_rounded),
              label: const Text('Vincular meu Telegram'),
            ),
          ),
        ],
      ),
    );
  }
}

class _AlertsCard extends ConsumerStatefulWidget {
  const _AlertsCard({required this.alerts});

  final AlertsInfo alerts;

  @override
  ConsumerState<_AlertsCard> createState() => _AlertsCardState();
}

class _AlertsCardState extends ConsumerState<_AlertsCard> {
  late bool _enabled = widget.alerts.enabled;
  late int _hour = widget.alerts.dailySummaryHour ?? 21;

  Future<void> _save() async {
    try {
      await ref.read(apiProvider).saveAlerts(enabled: _enabled, hour: _hour);
      if (mounted) showMessage(context, 'Alertas salvos.');
    } catch (e) {
      if (mounted) showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) => SectionCard(
    title: 'Alertas',
    child: Column(
      children: [
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Mandar alertas no Telegram'),
          value: _enabled,
          onChanged: (v) {
            setState(() => _enabled = v);
            _save();
          },
        ),
        Row(
          children: [
            const Expanded(child: Text('Resumo do dia às')),
            DropdownButton<int>(
              value: _hour,
              items: [
                for (var h = 0; h < 24; h++)
                  DropdownMenuItem(
                    value: h,
                    child: Text('${h.toString().padLeft(2, '0')}h'),
                  ),
              ],
              onChanged: _enabled
                  ? (v) {
                      if (v == null) return;
                      setState(() => _hour = v);
                      _save();
                    }
                  : null,
            ),
          ],
        ),
      ],
    ),
  );
}
