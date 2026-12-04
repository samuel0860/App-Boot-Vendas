# Achadinho Pro — app (Flutter)

App do Achadinho Pro para **Android (Google Play)** e **iOS (App Store)**. Usa a mesma conta e os mesmos dados do site
pela API (`/api/v1`, contrato em `Boot-Telegram/docs/API.md`). O app não tem banco próprio.

- Pacote / bundle: **`br.com.raizdev.achadinhopro`** (confirmado pelo dono em 01/12/2026; não muda depois de publicar)
- Flutter 3.44 · Dart 3.12 · Riverpod 3 · go_router · dio · freezed

## Como rodar

```bash
flutter pub get
dart run build_runner build            # gera os modelos (*.freezed.dart / *.g.dart)

# servidor de teste (HTTP liberado só aqui)
flutter run --flavor dev --dart-define-from-file=config/dev.json

# produção (só HTTPS)
flutter run --flavor prod --dart-define-from-file=config/prod.json
```

| Arquivo | O que define |
|---|---|
| `config/dev.json` | `FLAVOR=dev`, `API_BASE_URL=http://10.10.0.111:8765` |
| `config/prod.json` | `FLAVOR=prod`, `API_BASE_URL=https://bot.salesstack.tech` |
| `GOOGLE_SERVER_CLIENT_ID` | ID do cliente **Web** do Google (o mesmo `GOOGLE_CLIENT_ID` do servidor). Vazio = sem botão do Google |

### No navegador (só para testes)

```bash
flutter build web --dart-define-from-file=config/web.json
python3 tool/serve_web.py --port 8095 --backend http://10.10.0.111:8765
# abrir http://10.10.0.111:8095
```

O `serve_web.py` entrega o app e repassa `/api`, `/admin`, `/static`, `/termos` e `/privacidade` para o backend no
mesmo endereço (sem CORS). No navegador o token fica no `localStorage`, o Painel completo abre numa aba nova e não
há login com Google/Apple. A versão das lojas continua sendo a do Android/iOS.

No Android, o sabor `dev` instala como **"Achadinho Teste"** (`...achadinhopro.dev`), ao lado do app de produção.
Em produção, o app recusa endereço `http://` (`Env.ensureSecure`) e o Android bloqueia texto aberto (`network_security_config`).

## Verificação

```bash
flutter analyze      # sem avisos
flutter test         # modelos, camada de API (servidor falso), validações, formatação, rotas, segurança do WebView
```

## Como o app é organizado

```
lib/
  core/        env, cliente HTTP (token + 401 + 403 signup_required), sessão, rotas, tema, formatação, validações
  data/        ApiRepository (todas as chamadas) e modelos (freezed + json_serializable, dinheiro em Decimal)
  features/    telas: auth, home, bots, offers, finance, plan, account, menu, web (Painel completo), system
  widgets/     estados (skeleton, vazio, erro, sem internet), cartões, gráfico
test/          testes + respostas reais do servidor de teste em test/fixtures
tool/          render_icons_test.dart: gera os PNGs do ícone a partir do SVG do site
```

### Regra principal: o site e o app andam juntos

1. **Uma fonte de verdade.** Preço, limite de posts, nome e lista de planos, lojas e textos de situação vêm da API.
   O app não tem nada disso escrito no código.
2. **Telas nativas** para o dia a dia: Início, Bots, Ofertas (+ Postar pelo link), Ganhos, Meu plano, Minha conta.
3. **Painel completo** (WebView já logado via `POST /web-session`) para todo o resto. Só abre o próprio domínio;
   outro domínio abre no navegador.
4. **Configuração remota** (`GET /app/config`, editável em `/admin/platform → Aplicativo`, sem deploy):
   versão mínima (força atualização), aviso de manutenção, telas nativas ligadas/desligadas (desligada = abre a
   página do painel no lugar) e os itens do menu "No painel".
5. **Paridade:** veja `PARIDADE.md`.

## Pagamento — decisão registrada

**Versão 1: o plano é vendido só pelo site (Kiwify). O app não vende nada.** (decisão do dono, 01/12/2026)

- Meu plano mostra o plano atual, os limites, o uso de hoje e a comparação dos planos (tudo de `GET /plans`).
- Não há botão de assinar nem link de pagamento. Aparece só o texto **"Para mudar de plano, acesse sua conta pelo site."**,
  sem link, nas duas lojas.
- Existe uma chave remota `features.plan_web_link` (desligada) que mostra, **só no Android**, um link para a página
  do plano no painel. Não ligue sem rever a política do Google Play.

Regras conferidas em 01/12/2026 (confira de novo antes de cada envio):

- **Apple, Brasil:** desde junho/2026 (acordo com o CADE, iOS 26.5) a Apple permite link para pagamento fora do app
  no Brasil, com comissão (≈ 15%) e mantendo o IAP como opção. **Texto informativo sem link não paga nada** — é o
  que o app faz.
- **Google Play, Brasil:** o Brasil está no programa de escolha de cobrança (Play Billing + alternativa/links
  externos), com taxa reduzida e inscrição no Play Console. Sem inscrição, vale a cobrança do Google para vender
  assinatura dentro do app. Como o app não vende nada, nada disso se aplica na v1.
- Se um dia quiser vender no app: IAP/Play Billing (ou os programas acima) + endpoint de validação de recibos no
  backend. É uma fase nova.

## iOS em servidor Linux

Este servidor não compila iOS. Caminhos para gerar o `.ipa` (detalhes em `PUBLICAR.md`):

- **Codemagic** (mais simples): conecta o repositório, faz o login na conta Apple e assina sozinho.
- **GitHub Actions** com runner `macos-latest`: `flutter build ipa --flavor prod --dart-define-from-file=config/prod.json`
  com o certificado e o perfil em *secrets*.
- Ou um Mac com Xcode.

## Notificações push

Código pronto e dormente (`lib/core/push/`). Sem os arquivos do Firebase o app funciona igual, sem aviso. Para ligar: **BUILDS.md → seção 7**.
Servidor: `POST /push/register`, `DELETE /push/register`, `POST /push/test` (contrato em `BUILDS.md`).

## Nunca no Git

`.env`, `*.jks`/`*.keystore`, `android/key.properties`, `google-services.json`, `GoogleService-Info.plist`
(já estão no `.gitignore`). Senhas da conta de teste também não.
