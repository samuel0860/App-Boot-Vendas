# Contexto geral dos projetos — Achadinho Pro

> Documento para quem (pessoa ou IA) está pegando o trabalho do zero. Atualizado em 03/12/2026.
> **Não contém senhas nem tokens.** Eles ficam no `ACESSOS.md` e no `.env`, só no servidor, fora do Git.

## 1. O produto em uma frase

**Achadinho Pro** é uma plataforma para afiliados: bots que buscam ofertas na Shopee, Mercado Livre, Amazon e TikTok Shop
e publicam, com o link de afiliado do cliente, em canais do Telegram e grupos do WhatsApp. O cliente configura tudo
pelo **painel (site)** ou pelo **app**. Também há um **bot de vendas** (Telegram + PIX) para o cliente vender os próprios produtos.

Tudo é **uma conta só**: o que se muda no site aparece no app e vice-versa. O app não tem banco próprio.

## 2. Os três projetos

Todos ficam em `/srv/apps/sa/` no servidor (Linux, `10.10.0.111`) e cada um é um repositório Git separado.
(`Site-Aco-sales` está na mesma pasta, mas é **outro assunto**: site de uma empresa de aço. Não faz parte disto.)

| Projeto | Pasta | GitHub | Para que serve | Tecnologia |
|---|---|---|---|---|
| **Backend + painel** | `Boot-Telegram` | `samuel0860/Boot-Telegram` | API, painel web, bots, banco, pagamentos | Python, FastAPI, PostgreSQL 16, Docker, Alembic |
| **Site de vendas (funil)** | `site-vendas-bot` | `samuel0860/site-boot-vendas` | Página de divulgação que leva o visitante a criar conta/assinar | React 18, Vite, TypeScript, Tailwind 4, pré-renderizado (vite-react-ssg), nginx |
| **App** | `app-boot` | `samuel0860/App-Boot-Vendas` | App Android e iOS do cliente | Flutter 3.44, Dart 3.12, Riverpod 3, go_router, dio, freezed |

```
 visitante ──► site-vendas-bot ──► bot.salesstack.tech (painel: criar conta / assinar no Kiwify)
                                          │
 cliente ──► app Flutter ── /api/v1 ──────┤  Boot-Telegram (FastAPI)
 cliente ──► painel web ──────────────────┤   ├ backend      (painel + API)
                                          │   ├ offers_bot   (busca e posta ofertas)
 Telegram / WhatsApp ◄── posts dos bots ──┤   ├ telegram_bot (bot de vendas + PIX)
 Kiwify (webhook) ──► sobe/baixa o plano ─┘   ├ whatsapp     (Evolution API, 1 número por bot)
                                              ├ backup       (dump diário)
                                              └ postgres
```

---

## 3. Backend e painel — `Boot-Telegram`

### O que tem
- **Dois módulos independentes** que só dividem banco, painel e contas:
  - **Ofertas** (`offers/`): vários bots por conta, cada um com token do Telegram e número de WhatsApp próprios. Busca por loja
    (`mercadolivre.py`, `shopee.py`, `amazon.py`, `tiktok.py`), `collector.py` aplica filtros e ranking, `runtime.py` agenda,
    `posting.py`/`telegram_bot.py`/`whatsapp.py` publicam, `post_template.py` monta o texto, `price_history.py` e `diversity.py` evitam repetição.
  - **Vendas** (`sales/`): bot próprio no Telegram, PIX pelo Mercado Pago, cupons, upsell, recuperação de PIX, funil por origem.
- **API do app**: `api/v1*.py`, contrato documentado em `docs/API.md` (a fonte de verdade para o app).
- **Planos**: `core/plans.py` (Grátis, Pro, Agência). O plano é da conta. Preços **provisórios** (hoje R$ 49 e R$ 129).
- **Pagamento dos planos**: **só pelo site, via Kiwify**. `core/kiwify.py` recebe o webhook e muda o plano da conta sozinho
  (compra, renovação, reembolso, cancelamento). Link de cada plano vem do `.env` (`PLAN_CHECKOUT_PRO`, `PLAN_CHECKOUT_AGENCIA`).
- **Configuração remota do app**: `core/app_config.py`, `GET /app/config` (versão mínima, aviso de manutenção, telas ligadas).
  Editável em `/admin/platform → Aplicativo`, sem publicar app novo.
- Outros: login com Google/Apple, 2FA, LGPD (`core/lgpd.py`), alertas e resumo diário (`core/alert_service.py`), auditoria.

### Trabalho recente (03/12/2026, commits locais, **ainda sem push e sem reiniciar produção**)
- Limite de tentativas no login, 2FA, `/web-session`, link de entrada do app e esqueci a senha (mensagem igual para conta existente ou não).
- Nova tentativa + **disjuntor por loja** (`offers/resilience.py`): loja fora do ar não derruba o ciclo do bot.
- **Saúde**: `GET /api/v1/platform/health` e `/admin/platform/health` (só equipe), com aviso no Telegram.
- **Teste de contrato** com o app (`tests/test_app_contract.py`, snapshot em `tests/contract/`; para atualizar: `scripts/contract_snapshot.py`).
- **Teste de restauração do backup**: `make restore-check`.
- Estado da suíte: 349 passam, 1 falha antiga (`test_shopee_report.py::test_panel_shows_shopee_result`, procura um texto que saiu do Dashboard).

### Como rodar e operar
```bash
cp .env.example .env            # preencher; gerar chaves com: openssl rand -hex 32
docker compose up -d --build    # postgres, backend, telegram_bot, offers_bot, whatsapp, backup
make logs-backend | make logs-offers | make psql | make migrate | make test | make lint
make backup | make restore-check | make restore
```
- Painel de teste: `http://10.10.0.111:8765/admin/` (porta 8765). Produção do app/site: `https://bot.salesstack.tech`.
- Documentos: `README.md` (técnico), `GUIA.md` (uso diário), `docs/API.md` (contrato), `ACESSOS.md` (**confidencial, só no servidor**).
- O `.env` deste servidor está com `APP_ENV=development` e `PUBLIC_BASE_URL=http://localhost:8000`: é o **ambiente de teste**.
  Antes de produção: `APP_ENV=production`, `PUBLIC_BASE_URL=https://bot.salesstack.tech`, `APPLE_CLIENT_IDS`, `GOOGLE_CLIENT_ID`,
  `FORWARDED_ALLOW_IPS` (IP real do proxy; se errado, o bloqueio por IP pega todo mundo).

### Banco de dados
PostgreSQL 16 em Docker, volume `telegram_postgres_data`, porta só em `127.0.0.1`. Tamanho pequeno é suficiente por enquanto.
Backup diário às 3h, 14 dias, em `./backups/`. **Pendências:** copiar o backup para fora do servidor; limpar `promo_price_history`
(o `retention_service` só limpa `AccessLog` e `WebhookEvent`). Se um dia pesar, migrar para um Postgres gerenciado é dump + restore.

---

## 4. Site de vendas (funil) — `site-vendas-bot`

Página de divulgação com Hero, passos, recursos, vitrine, planos, perguntas frequentes e chamadas para ação. O botão leva ao painel
(`VITE_PANEL_URL`, padrão `https://bot.salesstack.tech`) e repassa os parâmetros de campanha (`utm_*`).

```bash
npm install
npm run dev
npm run build            # gera dist/ com HTML pré-renderizado + sitemap (scripts/seo.mjs)
npm run lint && npm run typecheck && npm test
```
- Planos e preços: `src/config/plans.ts` (**espelha o backend**; se mudar um, mude o outro). Dados da empresa: `src/config/site.ts`.
- Publicação: `PUBLICAR.md`. Container nginx na porta `127.0.0.1:8081`, HTTPS pelo Caddy na frente. Opcional: GA4 e Meta Pixel por variável.
- **Pendências antes de anunciar:** trocar todos os `TODO` de `site.ts` (domínio do site, WhatsApp e e-mail de suporte, razão social, CNPJ);
  definir preços finais; trocar as ilustrações pelas capturas reais; apontar o DNS e o Caddy; `?plan=pro` só funciona quando o backend aceitar o parâmetro.
- Documentos de design: `PROMPT_SITE.md`, `PROMPT_REDESIGN.md`.

---

## 5. App — `app-boot`

### Regras que mandam em tudo
1. **O site e o app andam juntos.** Preço, limites, planos, lojas e textos de situação vêm da API; nada disso fica escrito no código do app.
2. **Pagamento só pelo site.** O app não vende nada, não tem botão de assinar nem link de pagamento (regra das lojas). Mostra só
   "Para mudar de plano, acesse sua conta pelo site."
3. **Compatibilidade:** só **adicionar** campos e endpoints na API; nunca remover ou renomear enquanto houver app antigo instalado.
   Para quebrar de propósito, publique o app novo e só depois suba `min_version` em `/admin/platform → Aplicativo`.
4. Pacote/bundle: **`br.com.raizdev.achadinhopro`** (confirmado pelo dono; não muda depois de publicar).
5. Nenhuma conta de loja (Google Play / Apple) existe ainda. Conta de teste para revisores: usar a conta admin do backend (credenciais no `ACESSOS.md`).

### Telas (todas nativas)
Entrar/criar conta, Início (boas-vindas, **onboarding "Faltam X de N"**, atalhos, números), Bots (criar, busca e filtros, modelo do post com prévia,
Telegram, WhatsApp com QR Code, copiar, excluir, fluxograma), Ofertas (+ postar pelo link), Ganhos, Lojas e APIs, Estatísticas, Vendas
(catálogo, cupons, pedidos, transações, assinaturas, clientes, funil), Meu plano (só consulta), Minha conta (senha, 2FA, aparelhos, excluir conta),
Guia rápido, tema claro/escuro. Tabela completa em `PARIDADE.md`.

### Visual
Igual ao site: azul `#0131cd`, limão `#b9fc01`, fontes Sora e Inter, botão pílula limão. Cores em `lib/core/theme.dart`.
Responsivo: conteúdo com no máximo 720 px de largura em tablet/iPad, celular travado em retrato, fonte do sistema respeitada com teto de 150%.

### Como rodar e gerar builds (detalhes em `BUILDS.md`)
```bash
flutter pub get
flutter run --flavor dev  --dart-define-from-file=config/dev.json    # servidor de teste (HTTP, rede interna)
flutter run --flavor prod --dart-define-from-file=config/prod.json   # produção (só HTTPS)
flutter analyze && flutter test && flutter test tool/screenshots_test.dart

flutter build apk       --flavor prod --release --dart-define-from-file=config/prod.json   # apk/achadinho-pro.apk
flutter build appbundle --flavor prod --release --dart-define-from-file=config/prod.json   # Google Play
flutter build web --dart-define-from-file=config/web.json && python3 tool/serve_web.py --port 8095 --backend http://10.10.0.111:8765
```
- **iOS só compila em Mac:** `./tool/ios.sh` (simulador), `./tool/ios.sh device`, `./tool/ios.sh ipa`. No iOS não há sabor `dev` (usa `config/prod.json`).
  Já existe configuração de assinatura local (Personal Team). O app usa Sign in with Apple, que **só funciona com conta Apple Developer paga**.
- Prévia web de teste: `http://10.10.0.111:8095` (rede interna).
- O `apk/achadinho-pro.apk` é assinado com **chave de teste**; para a Google Play é preciso criar a chave (`PUBLICAR.md`).

### Armadilhas conhecidas
- **Build incremental pode devolver APK velho**: se o APK sair idêntico ao anterior depois de mexer no código, rode `flutter clean` e gere de novo.
- **Não rode `dart format` no projeto inteiro**: o código não segue o formato padrão e ele reescreve mais de cem arquivos.
- `flutter test tool/screenshots_test.dart` gera capturas em 320, 360, 430, fonte 2x e iPad, e falha se algo estourar a largura.
- Este servidor **não tem login no GitHub**: o `git push` é feito do VS Code/Mac. Se aparecer "divergent branches", use `git pull --rebase`.
- O onboarding do Início deduz o destino de cada passo pelo texto que a API manda; o ideal é o backend mandar uma chave fixa por passo (anotado em `PARIDADE.md`).
- Offline: mostra o último dado só enquanto a tela estiver aberta; abrir sem internet mostra erro.

### Publicar nas lojas
Checklist completo em `PUBLICAR.md` (Google Play US$ 25, Apple US$ 99/ano, textos da loja, política de dados, conta de demonstração).
Antes de cada envio: subir `version:` no `pubspec.yaml`, `flutter analyze`, `flutter test`, conferir de novo as regras de pagamento no Brasil.

---

## 6. Decisões já tomadas pelo dono (não perguntar de novo)
- ID do pacote `br.com.raizdev.achadinhopro`.
- Plano vendido **só pelo site (Kiwify)**; app sem compra, sem link de pagamento no iOS.
- Nenhuma conta de desenvolvedor ainda (nem Google Play nem Apple).
- Conta de revisão = conta admin existente (recomendado criar outra, sem superusuário, no plano Pro).
- Banco: só o Postgres em Docker; subir assim e trocar por um maior se pesar.

## 7. O que falta, em ordem sugerida
1. **Deploy do backend:** push dos commits locais, reiniciar `backend` e `offers_bot`, conferir `FORWARDED_ALLOW_IPS`.
2. Cópia do backup fora do servidor e limpeza do histórico de preços.
3. Corrigir o teste antigo do Dashboard; backend mandar chave fixa por passo do onboarding.
4. Site de vendas: trocar os `TODO`, DNS, Caddy, preços finais.
5. Contas de loja, chave de assinatura Android, `GOOGLE_SERVER_CLIENT_ID`, Sign in with Apple, depois enviar às lojas.
6. **Notificações** (ver seção 8).
7. Mais lojas (AliExpress é a mais viável; Magalu a confirmar; Kabum/Americanas normalmente só via redes como Awin ou Lomadee, sem busca)
   e canais (Discord é o mais simples, por webhook; Instagram exige conta comercial e aprovação da Meta).

## 8. Notificações sem ferramentas pagas — plano

| Fase | O que | Custo | Observação |
|---|---|---|---|
| 1 | **Telegram** para o dono da conta (bot de avisos) + **e-mail** (`core/mailer.py`) | grátis | Já existe `alert_service` com vínculo do Telegram. Só falta ampliar os eventos. |
| 1 | **Central de avisos dentro do app** (sino com contador; o app consulta `GET /notifications`) | grátis | Funciona em Android e iOS sem nada externo. Só chega com o app aberto. |
| 2 | **Push de verdade** pelo FCM (Firebase Cloud Messaging) | grátis | O FCM não cobra. No iOS ele entrega via APNs, que exige a conta Apple paga que você já precisa para publicar. |
| 2 | **Web Push** (PWA, chaves VAPID, `pywebpush`) para o painel no navegador | grátis | Sem Firebase. Não serve para o app nativo. |

Eventos úteis: bot parou, token do Telegram revogado, WhatsApp desconectou, credencial de loja expirou, limite do plano atingido, comissão nova,
loja fora do ar (o disjuntor novo já sabe). Tabela nova só se necessário e pequena (`notifications`: conta, tipo, texto, lida, data) com limpeza de 30 dias.
