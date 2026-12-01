import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import 'core/env.dart';
import 'core/format.dart';
import 'core/providers.dart';
import 'core/router.dart';
import 'core/theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Env.ensureSecure();
  Intl.defaultLocale = 'pt_BR';
  await initializeDateFormatting('pt_BR');
  Fmt.init();

  // sem nova tentativa automática: a tela mostra o erro e o botão "Tentar de novo"
  final container = ProviderContainer(retry: (_, _) => null);
  unawaited(container.read(sessionProvider.notifier).bootstrap());
  container.read(appConfigProvider);

  runApp(UncontrolledProviderScope(container: container, child: const AchadinhoApp()));
}

class AchadinhoApp extends ConsumerWidget {
  const AchadinhoApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'Achadinho Pro',
      debugShowCheckedModeBanner: Env.isDev,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      routerConfig: ref.watch(routerProvider),
      locale: const Locale('pt', 'BR'),
      supportedLocales: const [Locale('pt', 'BR')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
    );
  }
}
