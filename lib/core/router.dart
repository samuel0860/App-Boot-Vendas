import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/account/account_screen.dart';
import '../features/account/data_collected_screen.dart';
import '../features/account/security_screen.dart';
import '../features/admins/admins_screen.dart';
import '../features/history/history_screen.dart';
import '../features/stats/stats_screen.dart';
import '../features/stores/stores_screen.dart';
import '../features/auth/complete_signup_screen.dart';
import '../features/auth/login_screen.dart';
import '../features/auth/signup_screen.dart';
import '../features/auth/social_auth.dart';
import '../features/bots/bot_screen.dart';
import '../features/bots/bots_screen.dart';
import '../features/finance/finance_screen.dart';
import '../features/home/home_screen.dart';
import '../features/menu/menu_screen.dart';
import '../features/offers/import_screen.dart';
import '../features/offers/offers_screen.dart';
import '../features/plan/plan_screen.dart';
import '../features/sales/sales_routes.dart';
import '../features/system/system_screens.dart';
import '../features/help/help_screen.dart';
import '../features/web/web_link.dart';
import '../features/web/web_panel_screen.dart';
import '../widgets/push_widgets.dart';
import '../widgets/states.dart';
import 'push/push_service.dart';
import 'providers.dart';

final _rootKey = GlobalKey<NavigatorState>();

const _authPages = {'/login', '/signup'};
const _openPages = {'/data'};

/// Para onde mandar, conforme login, cadastro incompleto e versão mínima.
String? redirectFor({
  required String location,
  required SessionState session,
  required bool updateRequired,
}) {
  if (updateRequired) return location == '/update' ? null : '/update';
  if (session.status == SessionStatus.unknown) return location == '/splash' ? null : '/splash';
  if (session.status == SessionStatus.loggedOut) {
    return _authPages.contains(location) || _openPages.contains(location) ? null : '/login';
  }
  if (session.needsSignup) {
    return location == '/complete-signup' || _openPages.contains(location) ? null : '/complete-signup';
  }
  if (_authPages.contains(location) || const {'/splash', '/complete-signup', '/update'}.contains(location)) {
    return '/home';
  }
  return null;
}

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier(0);
  ref.listen(sessionProvider, (_, _) => refresh.value++);
  ref.listen(updateRequiredProvider, (_, _) => refresh.value++);
  ref.onDispose(refresh.dispose);

  Widget native(String feature, Widget screen, String title) {
    return Consumer(builder: (context, ref, _) {
      final config = ref.watch(appConfigProvider).value;
      if (config == null || config.feature(feature)) return screen;
      return WebPanelScreen(path: PanelPaths.fallbackFor[feature]!, title: title, embedded: true);
    });
  }

  return GoRouter(
    navigatorKey: _rootKey,
    initialLocation: '/splash',
    refreshListenable: refresh,
    redirect: (context, state) => redirectFor(
      location: state.matchedLocation,
      session: ref.read(sessionProvider),
      updateRequired: ref.read(updateRequiredProvider),
    ),
    routes: [
      GoRoute(path: '/splash', builder: (_, _) => const SplashScreen()),
      GoRoute(path: '/update', builder: (_, _) => const UpdateRequiredScreen()),
      GoRoute(path: '/login', builder: (_, _) => const LoginScreen()),
      GoRoute(path: '/signup', builder: (_, s) => SignupScreen(social: s.extra is SocialCredential ? s.extra as SocialCredential : null)),
      GoRoute(path: '/complete-signup', builder: (_, _) => const CompleteSignupScreen()),
      GoRoute(path: '/data', builder: (_, _) => const DataCollectedScreen()),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => AppShell(shell: shell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: '/home', builder: (_, _) => native('dashboard', const HomeScreen(), 'Início')),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/bots', builder: (_, _) => native('bots', const BotsScreen(), 'Bots')),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/offers',
              builder: (_, _) => native(
                'offers',
                Consumer(builder: (_, ref, _) {
                  final allow = ref.watch(appConfigProvider).value?.feature('offer_import') ?? true;
                  return OffersScreen(allowImport: allow);
                }),
                'Ofertas',
              ),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/finance', builder: (_, _) => native('finance', const FinanceScreen(), 'Ganhos')),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/menu', builder: (_, _) => const MenuScreen()),
          ]),
        ],
      ),
      GoRoute(parentNavigatorKey: _rootKey, path: '/offers/import', builder: (_, _) => const ImportOfferScreen()),
      GoRoute(parentNavigatorKey: _rootKey, path: '/plan', builder: (_, _) => native('plan', const PlanScreen(), 'Meu plano')),
      GoRoute(parentNavigatorKey: _rootKey, path: '/account', builder: (_, _) => native('account', const AccountScreen(), 'Minha conta')),
      GoRoute(parentNavigatorKey: _rootKey, path: '/help', builder: (_, _) => const HelpScreen()),
      GoRoute(parentNavigatorKey: _rootKey, path: '/stores', builder: (_, _) => const StoresScreen()),
      GoRoute(parentNavigatorKey: _rootKey, path: '/stats', builder: (_, _) => const StatsScreen()),
      GoRoute(parentNavigatorKey: _rootKey, path: '/history', builder: (_, _) => const HistoryScreen()),
      GoRoute(parentNavigatorKey: _rootKey, path: '/security', builder: (_, _) => const SecurityScreen()),
      GoRoute(parentNavigatorKey: _rootKey, path: '/admins', builder: (_, _) => const AdminsScreen()),
      ...salesRoutes(_rootKey),
      GoRoute(
        parentNavigatorKey: _rootKey,
        path: '/bots/:id',
        builder: (_, s) => BotScreen(
          botId: int.tryParse(s.pathParameters['id'] ?? '') ?? 0,
          initialSection: s.uri.queryParameters['section'],
        ),
      ),
      GoRoute(
        parentNavigatorKey: _rootKey,
        path: '/web',
        builder: (_, s) => WebPanelScreen(
          path: s.uri.queryParameters['path'] ?? PanelPaths.home,
          title: s.uri.queryParameters['title'],
        ),
      ),
    ],
  );
});

/// Barra inferior: Início, Bots, Ofertas, Ganhos e Menu (igual ao painel no celular).
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final online = ref.watch(onlineProvider).value ?? true;
    final maintenance = ref.watch(appConfigProvider).value?.maintenanceMessage;
    final banner = ref.watch(pushProvider.select((s) => s.banner));
    return PushPromptHost(
      child: Scaffold(
      body: Column(children: [
        if (!online) const OfflineBanner(),
        if (maintenance != null && maintenance.isNotEmpty) MaintenanceBanner(message: maintenance),
        if (banner != null) PushBanner(message: banner),
        Expanded(
          child: MediaQuery.removePadding(
            context: context,
            removeTop: !online || (maintenance != null && maintenance.isNotEmpty) || banner != null,
            child: shell,
          ),
        ),
      ]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: (i) => shell.goBranch(i, initialLocation: i == shell.currentIndex),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home_rounded), label: 'Início'),
          NavigationDestination(icon: Icon(Icons.smart_toy_outlined), selectedIcon: Icon(Icons.smart_toy_rounded), label: 'Bots'),
          NavigationDestination(icon: Icon(Icons.local_offer_outlined), selectedIcon: Icon(Icons.local_offer_rounded), label: 'Ofertas'),
          NavigationDestination(icon: Icon(Icons.payments_outlined), selectedIcon: Icon(Icons.payments_rounded), label: 'Ganhos'),
          NavigationDestination(icon: Icon(Icons.menu_rounded), selectedIcon: Icon(Icons.menu_open_rounded), label: 'Menu'),
        ],
      ),
      ),
    );
  }
}
