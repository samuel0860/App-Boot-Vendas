import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/api/api_exception.dart';
import '../../core/providers.dart';
import '../../core/validators.dart';
import '../../widgets/brand.dart';
import '../../widgets/states.dart';
import '../account/delete_account.dart';
import 'signup_fields.dart';

/// "Complete seu cadastro": pede só o que está em `signup.missing`.
class CompleteSignupScreen extends ConsumerStatefulWidget {
  const CompleteSignupScreen({super.key});

  @override
  ConsumerState<CompleteSignupScreen> createState() => _CompleteSignupScreenState();
}

class _CompleteSignupScreenState extends ConsumerState<CompleteSignupScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _document = TextEditingController();
  bool _accept = false;
  bool _acceptError = false;
  bool _busy = false;
  List<String> _errors = const [];

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _document.dispose();
    super.dispose();
  }

  Future<void> _submit(List<String> missing) async {
    final needsTerms = missing.contains('terms');
    final valid = _form.currentState!.validate();
    setState(() => _acceptError = needsTerms && !_accept);
    if (!valid || _acceptError) return;
    setState(() {
      _busy = true;
      _errors = const [];
    });
    try {
      final me = await ref.read(apiProvider).completeSignup(
            name: missing.contains('name') ? _name.text : null,
            phone: missing.contains('phone') ? _phone.text : null,
            document: missing.contains('document') ? Validators.digits(_document.text) : null,
            acceptTerms: needsTerms ? _accept : false,
          );
      ref.read(sessionProvider.notifier).setMe(me);
    } on ApiException catch (e) {
      if (!mounted) return;
      if (e.errors.isNotEmpty) {
        setState(() => _errors = e.errors);
      } else {
        showError(context, e);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final me = ref.watch(sessionProvider).me;
    final missing = me?.signup.missing ?? const <String>[];
    final legal = ref.watch(legalUrlsProvider);
    final onlyTerms = missing.length == 1 && missing.first == 'terms';
    return Scaffold(
      appBar: AppBar(
        title: Text(onlyTerms ? 'Termos atualizados' : 'Complete seu cadastro'),
        actions: [
          PopupMenuButton<String>(
            onSelected: (v) async {
              if (v == 'logout') await ref.read(sessionProvider.notifier).logout();
              if (v == 'delete' && context.mounted) await showDeleteAccountFlow(context, ref);
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'logout', child: Text('Sair')),
              PopupMenuItem(value: 'delete', child: Text('Excluir minha conta')),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          child: Form(
            key: _form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  onlyTerms
                      ? 'Atualizamos os Termos de Uso e a Política de Privacidade. Leia e aceite para continuar.'
                      : 'Para usar o app, precisamos destes dados. Eles são usados só na sua conta e na nota fiscal.',
                  style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
                ),
                const SizedBox(height: 20),
                ErrorList(errors: _errors),
                if (missing.contains('name')) ...[
                  TextFormField(
                    controller: _name,
                    textCapitalization: TextCapitalization.words,
                    decoration: const InputDecoration(labelText: 'Nome completo', prefixIcon: Icon(Icons.person_outline)),
                    validator: Validators.name,
                  ),
                  const SizedBox(height: 12),
                ],
                if (missing.contains('phone')) ...[PhoneField(controller: _phone), const SizedBox(height: 12)],
                if (missing.contains('document')) ...[DocumentField(controller: _document), const SizedBox(height: 12)],
                if (missing.contains('terms'))
                  TermsCheckbox(
                    value: _accept,
                    onChanged: (v) => setState(() {
                      _accept = v;
                      _acceptError = false;
                    }),
                    termsUrl: legal.terms,
                    privacyUrl: legal.privacy,
                    error: _acceptError ? 'Para continuar, aceite os Termos e a Política.' : null,
                  ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: _busy ? null : () => _submit(missing),
                  child: _busy
                      ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.4, color: Colors.white))
                      : const Text('Continuar'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
