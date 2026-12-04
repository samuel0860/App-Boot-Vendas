import 'dart:async';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../core/api/api_exception.dart';
import '../../core/providers.dart';
import '../../widgets/states.dart';

/// Só o próprio domínio abre dentro do app. O resto vai para o navegador.
bool isSameSite(Uri url, Uri site) =>
    (url.scheme == 'https' || url.scheme == 'http') &&
    url.scheme == site.scheme &&
    url.host.toLowerCase() == site.host.toLowerCase() &&
    url.port == site.port;

/// Caminho aceito pelo `web-session`: só páginas do painel.
bool isPanelPath(String path) =>
    (path == '/admin' || path.startsWith('/admin/')) &&
    !path.contains('//') &&
    !path.contains('\\') &&
    !path.contains('\n');

/// "Painel completo": o painel do site já logado, para tudo que ainda não tem tela nativa.
class WebPanelScreen extends ConsumerStatefulWidget {
  const WebPanelScreen({super.key, required this.path, this.title, this.embedded = false});

  final String path;
  final String? title;

  /// Dentro de uma aba (tela nativa desligada pelo servidor): sem botão de voltar.
  final bool embedded;

  @override
  ConsumerState<WebPanelScreen> createState() => _WebPanelScreenState();
}

class _WebPanelScreenState extends ConsumerState<WebPanelScreen> {
  WebViewController? _controller;
  Object? _error;
  int _progress = 0;
  Uri? _openedInTab;

  @override
  void initState() {
    super.initState();
    _open();
  }

  Future<void> _open() async {
    setState(() {
      _error = null;
      _controller = null;
    });
    final site = ref.read(siteUriProvider);
    final path = isPanelPath(widget.path) ? widget.path : '/admin/';
    Uri url;
    try {
      final link = Uri.parse((await ref.read(apiProvider).webSession(path)).url);
      // sempre no endereço que o app conhece (só o caminho e o código vêm do servidor)
      url = site.replace(path: link.path, query: link.hasQuery ? link.query : null);
    } on ApiException catch (e) {
      if (e.status == 404 || e.status == 405) {
        // servidor ainda sem o web-session: abre a página e o painel pede login
        url = site.replace(path: path);
      } else {
        if (mounted) setState(() => _error = e);
        return;
      }
    }
    if (kIsWeb) {
      // no navegador não existe WebView: abre o painel (mesmo endereço) numa aba nova
      final target = site.replace(path: url.path, query: url.hasQuery ? url.query : null);
      await launchUrl(target, webOnlyWindowName: '_blank');
      if (mounted) setState(() => _openedInTab = target);
      return;
    }
    if (!isSameSite(url, site)) {
      if (mounted) {
        setState(() => _error = const ApiException(code: 'invalid_url', message: 'Endereço do painel inválido.'));
      }
      return;
    }
    if (!mounted) return;
    final bg = Theme.of(context).scaffoldBackgroundColor;
    final controller = WebViewController();
    await controller.setJavaScriptMode(JavaScriptMode.unrestricted);
    await controller.setBackgroundColor(bg);
    await controller.enableZoom(false);
    await controller.setNavigationDelegate(NavigationDelegate(
        onNavigationRequest: (request) {
          final target = Uri.tryParse(request.url);
          if (target == null) return NavigationDecision.prevent;
          if (target.scheme == 'about' || isSameSite(target, site)) return NavigationDecision.navigate;
          // outro domínio (InfinitePay, Shopee, WhatsApp, mailto...): nunca roda dentro do app
          if (request.isMainFrame) unawaited(launchUrl(target, mode: LaunchMode.externalApplication));
          return NavigationDecision.prevent;
        },
        onProgress: (p) {
          if (mounted) setState(() => _progress = p);
        },
        onWebResourceError: (error) {
          if (error.isForMainFrame == true && mounted) {
            setState(() => _error = const ApiException(
                code: ApiException.offline, message: 'Não foi possível abrir o painel. Confira a internet.'));
          }
        },
      ));
    await controller.loadRequest(url);
    if (!mounted) return;
    setState(() => _controller = controller);
  }

  Future<void> _back() async {
    final c = _controller;
    if (c != null && await c.canGoBack()) {
      await c.goBack();
    } else if (mounted && !widget.embedded) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.title ?? 'Painel completo'),
          automaticallyImplyLeading: !widget.embedded,
          actions: [
            IconButton(tooltip: 'Recarregar', icon: const Icon(Icons.refresh_rounded), onPressed: _open),
          ],
          bottom: controller != null && _progress < 100 && _error == null
              ? PreferredSize(
                  preferredSize: const Size.fromHeight(2),
                  child: LinearProgressIndicator(value: _progress / 100, minHeight: 2),
                )
              : null,
        ),
        body: _openedInTab != null
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    const Icon(Icons.open_in_new_rounded, size: 40),
                    const SizedBox(height: 12),
                    const Text('O painel abriu numa aba nova do navegador.', textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      onPressed: () => launchUrl(_openedInTab!, webOnlyWindowName: '_blank'),
                      child: const Text('Abrir de novo'),
                    ),
                  ]),
                ),
              )
            : _error != null
            ? ListView(children: [ErrorState(error: _error!, onRetry: _open)])
            : controller == null
                ? const Center(child: CircularProgressIndicator())
                : WebViewWidget(controller: controller),
      ),
    );
  }
}
