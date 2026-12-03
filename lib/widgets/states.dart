import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/api/api_exception.dart';
import '../core/theme.dart';

/// Os estados de toda tela: carregando (skeleton), vazio, erro, sem internet e puxar para atualizar.
class AsyncBody<T> extends StatelessWidget {
  const AsyncBody({
    super.key,
    required this.value,
    required this.onRefresh,
    required this.builder,
    this.isEmpty,
    this.empty,
    this.skeleton,
    this.errorBuilder,
  });

  final AsyncValue<T> value;
  final Future<void> Function() onRefresh;

  /// Recebe os dados e devolve a lista de widgets da tela.
  final List<Widget> Function(T data) builder;
  final bool Function(T data)? isEmpty;
  final Widget? empty;
  final Widget? skeleton;

  /// Erro com tela própria (ex.: plano sem a função). Devolva null para o padrão.
  final Widget? Function(Object error)? errorBuilder;

  @override
  Widget build(BuildContext context) {
    final List<Widget> children;
    final data = value.value;
    if (value.hasValue && data is T) {
      children = (isEmpty?.call(data) ?? false) && empty != null ? [empty!] : builder(data);
    } else if (value.hasError) {
      children = [errorBuilder?.call(value.error!) ?? ErrorState(error: value.error!, onRetry: onRefresh)];
    } else {
      children = [skeleton ?? const SkeletonList()];
    }
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
        children: [
          if (value.isLoading && value.hasValue) const LinearProgressIndicator(minHeight: 2),
          // a atualização falhou, mas o último dado carregado continua na tela
          if (value.hasError && value.hasValue && !value.isLoading) _StaleBanner(error: value.error!, onRetry: onRefresh),
          ...children,
        ],
      ),
    );
  }
}

class EmptyState extends StatelessWidget {
  const EmptyState({super.key, required this.icon, required this.title, this.message, this.action});

  final IconData icon;
  final String title;
  final String? message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final muted = context.colors.muted;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 16),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: context.colors.primarySoft, shape: BoxShape.circle),
            child: Icon(icon, size: 34, color: Theme.of(context).colorScheme.primary),
          ),
          const SizedBox(height: 16),
          Text(title, textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleMedium),
          if (message != null) ...[
            const SizedBox(height: 6),
            Text(message!, textAlign: TextAlign.center, style: TextStyle(color: muted)),
          ],
          if (action != null) ...[const SizedBox(height: 16), action!],
        ],
      ),
    );
  }
}

class ErrorState extends StatelessWidget {
  const ErrorState({super.key, required this.error, required this.onRetry});

  final Object error;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    final api = error is ApiException ? error as ApiException : null;
    final offline = api?.isOffline ?? false;
    return EmptyState(
      icon: offline ? Icons.wifi_off_rounded : Icons.error_outline_rounded,
      title: offline ? 'Sem internet' : 'Não foi possível carregar',
      message: api?.message ?? 'Algo deu errado. Tente de novo.',
      action: FilledButton.icon(
        onPressed: onRetry,
        icon: const Icon(Icons.refresh_rounded),
        label: const Text('Tentar de novo'),
      ),
    );
  }
}

/// Bloco cinza animado enquanto carrega.
class Skeleton extends StatefulWidget {
  const Skeleton({super.key, this.height = 16, this.width, this.radius = 10});

  final double height;
  final double? width;
  final double radius;

  @override
  State<Skeleton> createState() => _SkeletonState();
}

class _SkeletonState extends State<Skeleton> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context).colorScheme.surfaceContainerHighest;
    return FadeTransition(
      opacity: Tween(begin: .45, end: 1.0).animate(_c),
      child: Container(
        height: widget.height,
        width: widget.width,
        decoration: BoxDecoration(color: base, borderRadius: BorderRadius.circular(widget.radius)),
      ),
    );
  }
}

class SkeletonList extends StatelessWidget {
  const SkeletonList({super.key, this.count = 4, this.itemHeight = 96, this.grid = false});

  final int count;
  final double itemHeight;
  final bool grid;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Carregando',
      child: Column(
        children: [
          if (grid)
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.7,
              children: List.generate(4, (_) => const Skeleton(height: 80, radius: 14)),
            ),
          if (grid) const SizedBox(height: 12),
          for (var i = 0; i < count; i++) ...[
            Skeleton(height: itemHeight, radius: 14),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}

/// Aviso fixo de "sem internet" no topo.
class OfflineBanner extends StatelessWidget {
  const OfflineBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Material(
      color: c.warnSoft,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(children: [
            Icon(Icons.wifi_off_rounded, size: 18, color: c.warn),
            const SizedBox(width: 8),
            const Expanded(child: Text('Sem internet. Os dados podem estar desatualizados.')),
          ]),
        ),
      ),
    );
  }
}

/// Mostra o erro da API num aviso rápido.
void showError(BuildContext context, Object error) {
  final message = error is ApiException ? error.message : 'Algo deu errado. Tente de novo.';
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

void showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

/// "Mostrando o último dado": aparece quando a atualização falha (ex.: sem internet) e já havia dado na tela.
class _StaleBanner extends StatelessWidget {
  const _StaleBanner({required this.error, required this.onRetry});

  final Object error;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final offline = error is ApiException && (error as ApiException).isOffline;
    return Semantics(
      liveRegion: true,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.fromLTRB(12, 4, 4, 4),
        decoration: BoxDecoration(
          color: c.warn.withValues(alpha: .14),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: c.warn.withValues(alpha: .5)),
        ),
        child: Row(children: [
          Icon(offline ? Icons.wifi_off_rounded : Icons.history_rounded, size: 18, color: c.warn),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              offline ? 'Sem conexão. Mostrando o último dado carregado.' : 'Não deu para atualizar. Mostrando o último dado carregado.',
              style: const TextStyle(fontSize: 13),
            ),
          ),
          TextButton(onPressed: onRetry, child: const Text('Tentar de novo')),
        ]),
      ),
    );
  }
}
