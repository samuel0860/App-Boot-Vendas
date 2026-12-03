import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/api/api_exception.dart';
import '../../core/providers.dart';
import '../../core/theme.dart';
import '../../core/validators.dart';
import '../../data/models/me.dart';
import '../../widgets/brand.dart';
import '../../widgets/states.dart';
import 'social_auth.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _code = TextEditingController();
  bool _busy = false;
  bool _hidePassword = true;

  /// Depois de `2fa_required`, refaz o mesmo login com o código.
  Future<AuthResponse> Function(String? code)? _pending2fa;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _code.dispose();
    super.dispose();
  }

  Future<void> _run(
    Future<AuthResponse> Function(String? code) call, {
    SocialCredential? social,
  }) async {
    setState(() => _busy = true);
    try {
      final response = await call(
        _pending2fa != null ? _code.text.trim() : null,
      );
      await ref.read(sessionProvider.notifier).signIn(response);
    } on ApiException catch (e) {
      if (!mounted) return;
      if (e.code == '2fa_required') {
        setState(() => _pending2fa = call);
        showMessage(
          context,
          'Digite o código de 6 dígitos do aplicativo autenticador.',
        );
      } else if ((e.code == 'google_not_linked' ||
              e.code == 'apple_not_linked') &&
          social != null) {
        await _offerSignup(social, e.message);
      } else {
        showError(context, e);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _offerSignup(SocialCredential social, String message) async {
    final create = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Conta não encontrada'),
        content: Text(
          '$message\n\nQuer criar uma conta grátis com o ${social.label}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Agora não'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Criar conta'),
          ),
        ],
      ),
    );
    if (create == true && mounted) {
      unawaited(context.push('/signup', extra: social));
    }
  }

  void _submitPassword() {
    if (_pending2fa != null) {
      if (Validators.digits(_code.text).length != 6) {
        showMessage(context, 'O código tem 6 números.');
        return;
      }
      unawaited(_run(_pending2fa!));
      return;
    }
    if (!_form.currentState!.validate()) return;
    final api = ref.read(apiProvider);
    unawaited(
      _run(
        (code) => api.login(
          email: _email.text,
          password: _password.text,
          code: code,
          device: deviceName(),
        ),
      ),
    );
  }

  Future<void> _social(Future<SocialCredential> Function() get) async {
    try {
      final cred = await get();
      final api = ref.read(apiProvider);
      await _run(
        (code) => cred.provider == SocialProvider.google
            ? api.loginGoogle(
                idToken: cred.token,
                code: code,
                device: deviceName(),
              )
            : api.loginApple(
                identityToken: cred.token,
                name: cred.name,
                code: code,
                device: deviceName(),
              ),
        social: cred,
      );
    } on SocialCancelled {
      return;
    } catch (e) {
      if (mounted) showError(context, e);
    }
  }

  Future<void> _forgot() async {
    final controller = TextEditingController(text: _email.text);
    final email = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Esqueci minha senha'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Digite o e-mail da sua conta. Vamos mandar um link para criar uma senha nova.',
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email],
              decoration: const InputDecoration(labelText: 'E-mail'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, controller.text),
            child: const Text('Enviar link'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (email == null || !mounted) return;
    if (Validators.email(email) != null) {
      showMessage(context, 'Digite um e-mail válido.');
      return;
    }
    try {
      final msg = await ref.read(apiProvider).forgotPassword(email);
      if (mounted) showMessage(context, msg);
    } catch (e) {
      if (mounted) showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final config = ref.watch(appConfigProvider).value;
    final google =
        SocialAuth.googleAvailable && (config?.feature('google_login') ?? true);
    final apple =
        SocialAuth.appleAvailable && (config?.feature('apple_login') ?? true);
    final twoFa = _pending2fa != null;
    return Scaffold(
      backgroundColor: AppTheme.azul,
      body: AuthBackdrop(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: AutofillGroup(
                  child: Form(
                    key: _form,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Center(child: AppLogo(size: 76)),
                        const SizedBox(height: 16),
                        Text(
                          'Achadinho Pro',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(color: Colors.white),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Entre com a mesma conta do site.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFFEAEEFF),
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Container(
                          padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.surface,
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(
                              color: Theme.of(context).dividerColor,
                            ),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x66000B33),
                                blurRadius: 40,
                                offset: Offset(0, 18),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              if (!twoFa) ...[
                                TextFormField(
                                  controller: _email,
                                  keyboardType: TextInputType.emailAddress,
                                  textInputAction: TextInputAction.next,
                                  autofillHints: const [
                                    AutofillHints.email,
                                    AutofillHints.username,
                                  ],
                                  decoration: const InputDecoration(
                                    labelText: 'E-mail',
                                    prefixIcon: Icon(Icons.mail_outline),
                                  ),
                                  validator: (v) => Validators.required(
                                    v,
                                    'Digite seu e-mail.',
                                  ),
                                ),
                                const SizedBox(height: 12),
                                TextFormField(
                                  controller: _password,
                                  obscureText: _hidePassword,
                                  textInputAction: TextInputAction.done,
                                  autofillHints: const [AutofillHints.password],
                                  onFieldSubmitted: (_) => _submitPassword(),
                                  decoration: InputDecoration(
                                    labelText: 'Senha',
                                    prefixIcon: const Icon(Icons.lock_outline),
                                    suffixIcon: IconButton(
                                      tooltip: _hidePassword
                                          ? 'Mostrar senha'
                                          : 'Esconder senha',
                                      icon: Icon(
                                        _hidePassword
                                            ? Icons.visibility_outlined
                                            : Icons.visibility_off_outlined,
                                      ),
                                      onPressed: () => setState(
                                        () => _hidePassword = !_hidePassword,
                                      ),
                                    ),
                                  ),
                                  validator: (v) => Validators.required(
                                    v,
                                    'Digite sua senha.',
                                  ),
                                ),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: TextButton(
                                    onPressed: _busy ? null : _forgot,
                                    child: const Text('Esqueci minha senha'),
                                  ),
                                ),
                              ] else ...[
                                Text(
                                  'Verificação em duas etapas',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleMedium,
                                ),
                                const SizedBox(height: 6),
                                const Text(
                                  'Abra o aplicativo autenticador e digite o código de 6 números.',
                                ),
                                const SizedBox(height: 12),
                                TextField(
                                  controller: _code,
                                  autofocus: true,
                                  keyboardType: TextInputType.number,
                                  maxLength: 6,
                                  autofillHints: const [
                                    AutofillHints.oneTimeCode,
                                  ],
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                  ],
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 26,
                                    letterSpacing: 8,
                                    fontWeight: FontWeight.w700,
                                  ),
                                  decoration: const InputDecoration(
                                    counterText: '',
                                    hintText: '000000',
                                  ),
                                  onSubmitted: (_) => _submitPassword(),
                                ),
                                TextButton(
                                  onPressed: _busy
                                      ? null
                                      : () =>
                                            setState(() => _pending2fa = null),
                                  child: const Text('Voltar'),
                                ),
                              ],
                              const SizedBox(height: 8),
                              FilledButton(
                                onPressed: _busy ? null : _submitPassword,
                                child: _busy
                                    ? const SizedBox(
                                        width: 22,
                                        height: 22,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2.4,
                                          color: AppTheme.azulNoite,
                                        ),
                                      )
                                    : Text(twoFa ? 'Confirmar' : 'Entrar'),
                              ),
                              if (!twoFa && (google || apple)) ...[
                                const SizedBox(height: 20),
                                Row(
                                  children: [
                                    const Expanded(child: Divider()),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                      ),
                                      child: Text(
                                        'ou',
                                        style: TextStyle(
                                          color: Theme.of(
                                            context,
                                          ).colorScheme.onSurfaceVariant,
                                        ),
                                      ),
                                    ),
                                    const Expanded(child: Divider()),
                                  ],
                                ),
                                const SizedBox(height: 20),
                                if (apple) ...[
                                  FilledButton.icon(
                                    style: FilledButton.styleFrom(
                                      backgroundColor:
                                          Theme.of(context).brightness ==
                                              Brightness.dark
                                          ? Colors.white
                                          : Colors.black,
                                      foregroundColor:
                                          Theme.of(context).brightness ==
                                              Brightness.dark
                                          ? Colors.black
                                          : Colors.white,
                                    ),
                                    onPressed: _busy
                                        ? null
                                        : () => _social(SocialAuth.apple),
                                    icon: const Icon(Icons.apple, size: 22),
                                    label: const Text('Entrar com Apple'),
                                  ),
                                  const SizedBox(height: 12),
                                ],
                                if (google)
                                  OutlinedButton.icon(
                                    onPressed: _busy
                                        ? null
                                        : () => _social(SocialAuth.google),
                                    icon: const Text(
                                      'G',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w900,
                                        fontSize: 18,
                                        color: Color(0xFF4285F4),
                                      ),
                                    ),
                                    label: const Text('Entrar com Google'),
                                  ),
                              ],
                              if (!twoFa) ...[
                                const SizedBox(height: 28),
                                Wrap(
                                  alignment: WrapAlignment.center,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    const Text('Ainda não tem conta?'),
                                    TextButton(
                                      onPressed: _busy
                                          ? null
                                          : () => context.push('/signup'),
                                      child: const Text('Criar conta'),
                                    ),
                                  ],
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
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
