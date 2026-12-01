import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/api/api_exception.dart';
import '../../core/providers.dart';
import '../../core/validators.dart';
import '../../widgets/brand.dart';
import '../../widgets/states.dart';
import 'signup_fields.dart';
import 'social_auth.dart';

/// Criar conta (plano Grátis). Com Google/Apple, não pede e-mail nem senha.
class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key, this.social});

  final SocialCredential? social;

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.social?.name ?? '');
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _document = TextEditingController();
  final _password = TextEditingController();
  bool _accept = false;
  bool _acceptError = false;
  bool _busy = false;
  bool _hidePassword = true;
  List<String> _errors = const [];

  @override
  void dispose() {
    for (final c in [_name, _email, _phone, _document, _password]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _submit() async {
    final valid = _form.currentState!.validate();
    setState(() => _acceptError = !_accept);
    if (!valid || !_accept) return;
    setState(() {
      _busy = true;
      _errors = const [];
    });
    final social = widget.social;
    try {
      final response = await ref.read(apiProvider).createAccount(
            name: _name.text,
            email: social == null ? _email.text : null,
            phone: _phone.text,
            document: Validators.digits(_document.text),
            password: social == null ? _password.text : null,
            googleIdToken: social?.provider == SocialProvider.google ? social!.token : null,
            appleIdentityToken: social?.provider == SocialProvider.apple ? social!.token : null,
            acceptTerms: _accept,
            device: deviceName(),
          );
      await ref.read(sessionProvider.notifier).signIn(response);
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
    final legal = ref.watch(legalUrlsProvider);
    final social = widget.social;
    return Scaffold(
      appBar: AppBar(title: const Text('Criar conta')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: AutofillGroup(
                child: Form(
                  key: _form,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        social == null
                            ? 'Comece no plano Grátis. Você pode mudar de plano quando quiser pelo site.'
                            : 'Falta pouco: complete os dados para criar sua conta com o ${social.label}.',
                        style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
                      ),
                      const SizedBox(height: 20),
                      ErrorList(errors: _errors),
                      TextFormField(
                        controller: _name,
                        textCapitalization: TextCapitalization.words,
                        textInputAction: TextInputAction.next,
                        autofillHints: const [AutofillHints.name],
                        decoration: const InputDecoration(labelText: 'Nome completo', prefixIcon: Icon(Icons.person_outline)),
                        validator: Validators.name,
                      ),
                      const SizedBox(height: 12),
                      if (social == null) ...[
                        TextFormField(
                          controller: _email,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          autofillHints: const [AutofillHints.email],
                          decoration: const InputDecoration(labelText: 'E-mail', prefixIcon: Icon(Icons.mail_outline)),
                          validator: Validators.email,
                        ),
                        const SizedBox(height: 12),
                      ] else if (social.email != null) ...[
                        InputDecorator(
                          decoration: InputDecoration(labelText: 'E-mail (${social.label})', prefixIcon: const Icon(Icons.mail_outline)),
                          child: Text(social.email!),
                        ),
                        const SizedBox(height: 12),
                      ],
                      PhoneField(controller: _phone),
                      const SizedBox(height: 12),
                      DocumentField(controller: _document),
                      const SizedBox(height: 12),
                      if (social == null) ...[
                        TextFormField(
                          controller: _password,
                          obscureText: _hidePassword,
                          autofillHints: const [AutofillHints.newPassword],
                          decoration: InputDecoration(
                            labelText: 'Senha',
                            helperText: 'Pelo menos 10 caracteres, com letras e números.',
                            prefixIcon: const Icon(Icons.lock_outline),
                            suffixIcon: IconButton(
                              tooltip: _hidePassword ? 'Mostrar senha' : 'Esconder senha',
                              icon: Icon(_hidePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                              onPressed: () => setState(() => _hidePassword = !_hidePassword),
                            ),
                          ),
                          validator: Validators.password,
                        ),
                        const SizedBox(height: 8),
                      ],
                      TermsCheckbox(
                        value: _accept,
                        onChanged: (v) => setState(() {
                          _accept = v;
                          _acceptError = false;
                        }),
                        termsUrl: legal.terms,
                        privacyUrl: legal.privacy,
                        error: _acceptError ? 'Para criar a conta, aceite os Termos e a Política.' : null,
                      ),
                      const SizedBox(height: 16),
                      FilledButton(
                        onPressed: _busy ? null : _submit,
                        child: _busy
                            ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.4, color: Colors.white))
                            : const Text('Criar conta grátis'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
