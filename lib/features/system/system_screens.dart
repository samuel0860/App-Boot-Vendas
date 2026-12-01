import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers.dart';
import '../../core/theme.dart';
import '../../widgets/brand.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) => const Scaffold(
        body: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            AppLogo(size: 88),
            SizedBox(height: 24),
            SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2.5)),
          ]),
        ),
      );
}

/// Versão abaixo da mínima (`min_version` do /app/config).
class UpdateRequiredScreen extends ConsumerWidget {
  const UpdateRequiredScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(appConfigProvider).value;
    final store = kIsWeb ? null : config?.storeUrls[Platform.isIOS ? 'ios' : 'android'];
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              const AppLogo(size: 80),
              const SizedBox(height: 24),
              Text('Atualize o app', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              const Text('Esta versão do Achadinho Pro ficou antiga. Atualize para continuar usando.', textAlign: TextAlign.center),
              const SizedBox(height: 24),
              if (store != null && store.isNotEmpty)
                FilledButton.icon(
                  onPressed: () => openExternal(store),
                  icon: const Icon(Icons.system_update_rounded),
                  label: const Text('Atualizar agora'),
                ),
              TextButton(
                onPressed: () => ref.read(appConfigProvider.notifier).reload(),
                child: const Text('Já atualizei'),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

/// Aviso de manutenção (`maintenance_message`).
class MaintenanceBanner extends StatelessWidget {
  const MaintenanceBanner({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Material(
      color: c.infoSoft,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(children: [
            Icon(Icons.construction_rounded, size: 18, color: c.info),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ]),
        ),
      ),
    );
  }
}
