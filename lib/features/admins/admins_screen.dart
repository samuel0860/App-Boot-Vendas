import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/api/api_exception.dart';
import '../../core/format.dart';
import '../../core/providers.dart';
import '../../core/theme.dart';
import '../../data/models/account_settings.dart';
import '../../data/repos/stores_repo.dart';
import '../../widgets/cards.dart';
import '../../widgets/states.dart';

final adminsProvider = FutureProvider.autoDispose<AdminsResponse>((ref) => ref.read(apiProvider).admins());

/// Acessos da conta: outras pessoas que entram no painel.
class AdminsScreen extends ConsumerWidget {
  const AdminsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(adminsProvider);
    Future<void> refresh() async {
      ref.invalidate(adminsProvider);
      await ref.read(adminsProvider.future).then((_) {}, onError: (_) {});
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Acessos da conta')),
      floatingActionButton: value.value == null
          ? null
          : FloatingActionButton.extended(
              onPressed: () async {
                final created = await showModalBottomSheet<bool>(
                  context: context,
                  isScrollControlled: true,
                  showDragHandle: true,
                  builder: (_) => _NewAdminSheet(info: value.value!),
                );
                if (created == true) ref.invalidate(adminsProvider);
              },
              icon: const Icon(Icons.person_add_alt_rounded),
              label: const Text('Novo acesso'),
            ),
      body: AsyncBody<AdminsResponse>(
        value: value,
        onRefresh: refresh,
        builder: (r) => [
          for (final a in r.items)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: CircleAvatar(child: Text(a.username.isEmpty ? '?' : a.username[0].toUpperCase())),
                title: Text(a.isMe ? '${a.username} (você)' : a.username, style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text([
                  a.roleLabel ?? a.role ?? '',
                  if (a.email != null) a.email!,
                  'Último acesso: ${Fmt.dateTime(a.lastLoginAt, empty: 'nunca')}',
                ].where((s) => s.isNotEmpty).join('\n')),
                isThreeLine: true,
                trailing: a.canToggle
                    ? Switch(
                        value: a.isActive,
                        onChanged: (v) async {
                          try {
                            await ref.read(apiProvider).setAdminActive(a.id, v);
                            ref.invalidate(adminsProvider);
                          } catch (e) {
                            if (context.mounted) showError(context, e);
                          }
                        },
                      )
                    : (a.isActive ? null : Pill(label: 'Desativado', color: context.colors.muted)),
              ),
            ),
        ],
      ),
    );
  }
}

class _NewAdminSheet extends ConsumerStatefulWidget {
  const _NewAdminSheet({required this.info});

  final AdminsResponse info;

  @override
  ConsumerState<_NewAdminSheet> createState() => _NewAdminSheetState();
}

class _NewAdminSheetState extends ConsumerState<_NewAdminSheet> {
  final _user = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  late String _role = widget.info.roles.isNotEmpty ? widget.info.roles.first.key : 'operator';
  bool _busy = false;
  Map<String, String> _errors = const {};

  @override
  void dispose() {
    _user.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _busy = true);
    try {
      await ref.read(apiProvider).createAdmin(
          username: _user.text, email: _email.text, password: _password.text, superuser: _role == 'superuser');
      if (mounted) {
        showMessage(context, 'Acesso criado.');
        Navigator.pop(context, true);
      }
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
    final info = widget.info;
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text('Novo acesso', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          TextField(
            controller: _user,
            decoration: InputDecoration(labelText: 'Usuário', helperText: info.usernameRule, errorText: _errors['username']),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(labelText: 'E-mail', errorText: _errors['email']),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _password,
            obscureText: true,
            decoration: InputDecoration(labelText: 'Senha inicial', helperText: info.passwordRule, helperMaxLines: 2, errorText: _errors['password']),
          ),
          const SizedBox(height: 12),
          for (final r in info.roles)
            ListTile(
              contentPadding: EdgeInsets.zero,
              onTap: () => setState(() => _role = r.key),
              leading: Icon(_role == r.key ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                  color: _role == r.key ? Theme.of(context).colorScheme.primary : null),
              title: Text(r.label),
              subtitle: r.description == null ? null : Text(r.description!),
            ),
          const SizedBox(height: 12),
          FilledButton(onPressed: _busy ? null : _save, child: const Text('Criar acesso')),
        ]),
      ),
    );
  }
}
