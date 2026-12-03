import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import 'core/env.dart';
import 'core/theme_mode.dart';
import 'core/format.dart';
import 'core/providers.dart';
import 'core/push/push_service.dart';
import 'core/router.dart';
import 'core/theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Env.ensureSecure();
  Intl.defaultLocale = 'pt_BR';
  await initializeDateFormatting('pt_BR');
  Fmt.init();
  _lockPhonesToPortrait();

  // sem nova tentativa automática: a tela mostra o erro e o botão "Tentar de novo"
  final container = ProviderContainer(retry: (_, _) => null);
  unawaited(container.read(sessionProvider.notifier).bootstrap());
  container.read(appConfigProvider);
  container.read(pushSessionBridgeProvider); // notificações: liga depois do login, só se o Firebase estiver configurado

  runApp(UncontrolledProviderScope(container: container, child: const AchadinhoApp()));
}

/// Celular fica em retrato; tablet e iPad giram livremente.
void _lockPhonesToPortrait() {
  final view = WidgetsBinding.instance.platformDispatcher.views.first;
  final shortest = view.physicalSize.shortestSide / view.devicePixelRatio;
  if (shortest < 600) {
    SystemChrome.setPreferredOrientations(const [DeviceOrientation.portraitUp]);
  }
}

/// Largura máxima do conteúdo: em tablet/iPad o app não estica pela tela toda.
const double kMaxContentWidth = 720;

class AchadinhoApp extends ConsumerWidget {
  const AchadinhoApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'Achadinho Pro',
      debugShowCheckedModeBanner: Env.isDev,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ref.watch(themeModeProvider),
      routerConfig: ref.watch(routerProvider),
      builder: (context, child) {
        final mq = MediaQuery.of(context);
        // fonte do sistema respeitada, mas com teto para o layout não quebrar
        final theme = Theme.of(context);
        return MediaQuery(
          data: mq.copyWith(textScaler: mq.textScaler.clamp(minScaleFactor: 0.85, maxScaleFactor: 1.5)),
          // "Reduzir movimento" do sistema: troca de tela sem animação
          child: Theme(
            data: mq.disableAnimations ? theme.copyWith(pageTransitionsTheme: const _NoMotionTransitions()) : theme,
            child: ColoredBox(
              color: theme.scaffoldBackgroundColor,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: kMaxContentWidth),
                  child: child ?? const SizedBox.shrink(),
                ),
              ),
            ),
          ),
        );
      },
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

class _NoMotionBuilder extends PageTransitionsBuilder {
  const _NoMotionBuilder();

  @override
  Widget buildTransitions<T>(PageRoute<T> route, BuildContext context, Animation<double> animation,
          Animation<double> secondaryAnimation, Widget child) =>
      child;
}

class _NoMotionTransitions extends PageTransitionsTheme {
  const _NoMotionTransitions()
      : super(builders: const {
          TargetPlatform.android: _NoMotionBuilder(),
          TargetPlatform.iOS: _NoMotionBuilder(),
          TargetPlatform.linux: _NoMotionBuilder(),
          TargetPlatform.macOS: _NoMotionBuilder(),
          TargetPlatform.windows: _NoMotionBuilder(),
        });
}
