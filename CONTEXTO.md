# Contexto geral dos projetos — ShotPromo (antes "Achadinho Pro")

> Documento para quem (pessoa ou IA) está pegando o trabalho do zero. Atualizado em 04/12/2026 (produção já está na VPS).
> **Não contém senhas nem tokens.** Eles ficam no `ACESSOS.md` e no `.env`, só no servidor, fora do Git.

## 1. O produto em uma frase

**ShotPromo** é uma plataforma para afiliados: bots que buscam ofertas na Shopee, Mercado Livre, Amazon, TikTok Shop e AliExpress
e publicam, com o link de afiliado do cliente, em canais do Telegram e grupos do WhatsApp. O cliente configura tudo
pelo **painel (site)** ou pelo **app**. Também há um **bot de vendas** (Telegram + PIX) para o cliente vender os próprios produtos.

Tudo é **uma conta só**: o que se muda no site aparece no app e vice-versa. O app não tem banco próprio.

## 2. Os três projetos

Todos ficam em `/srv/apps/sa/` no **servidor de desenvolvimento** (Linux, `10.10.0.111`) e cada um é um repositório Git separado.
A **produção** roda na VPS `root@189.12.98.110` (ver seção 2.1).
(`Site-Aco-sales` está na mesma pasta, mas é **outro assunto**: site de uma empresa de aço. Não faz parte disto.)

| Projeto | Pasta | GitHub | Para que serve | Tecnologia |
|---|---|---|---|---|
| **Backend + painel** | `Boot-Telegram` | `samuel0860/Boot-Telegram` | API, painel web, bots, banco, pagamentos | Python, FastAPI, PostgreSQL 16, Docker, Alembic |
| **Site de vendas (funil)** | `site-vendas-bot` | `samuel0860/site-boot-vendas` | Página de divulgação que leva o visitante a criar conta/assinar | React 18, Vite, TypeScript, Tailwind 4, pré-renderizado (vite-react-ssg), nginx |
| **App** | `app-boot` | `samuel0860/App-Boot-Vendas` | App Android e iOS do cliente | Flutter 3.44, Dart 3.12, Riverpod 3, go_router, dio, freezed |

```
 visitante ──► site-vendas-bot ──► bot.salesstack.tech (painel: criar conta / pagar o plano na InfinitePay)
                                          │
 cliente ──► app Flutter ── /api/v1 ──────┤  Boot-Telegram (FastAPI)
 cliente ──► painel web ──────────────────┤   ├ backend      (painel + API)
                                          │   ├ offers_bot   (busca e posta ofertas)
 Telegram / WhatsApp ◄── posts dos bots ──┤   ├ telegram_bot (bot de vendas + PIX)
 InfinitePay (webhook) ─► sobe o plano 30 dias ┘   ├ whatsapp     (Evolution API, 1 número por bot)
                                              ├ backup       (dump diário)
                                              └ postgres
```

### 2.1 Produção (VPS) — desde 04/12/2026
- Domínio **`salesstack.tech`** (o `raizdev.com.br` foi abandonado em todos os projetos; o ID do pacote do app **não** muda).
  - `bot.salesstack.tech` → painel + API (`127.0.0.1:8000`)
  - `bootpromo.salesstack.tech` → site de vendas (`127.0.0.1:8081`); `salesstack.tech` e `www` redirecionam (301) para ele
- VPS Debian 12, 2 CPU, 7,8 GB RAM, 99 GB de disco. ufw (22/80/443), fail2ban. Containers só publicam em `127.0.0.1`.
- **Nginx no host** (não Caddy; o Caddy antigo está parado em `/opt/proxy`), um arquivo por subdomínio em `/etc/nginx/conf.d/`;
  HTTPS Let's Encrypt via certbot (renovação pelo `certbot.timer`). Fontes versionadas em `Boot-Telegram/deploy/nginx/`
  (`instalar-nginx.sh`, `configurar-google.sh`). Para um site novo: copiar um `.conf`, trocar nome e porta, `nginx -t && systemctl reload nginx`, rodar o certbot.
- Código na VPS em `/opt/projetos/Boot-Telegram` e `/opt/projetos/site-vendas-bot`. O `.env` de produção existe **só lá**
  (`APP_ENV=production`, `PUBLIC_BASE_URL=https://bot.salesstack.tech`, `FORWARDED_ALLOW_IPS=*`). Senha do admin em `/root/ACESSOS-producao.md` (chmod 600).
- **Como publicar (não há rsync/git login na VPS):** gerar `tar.gz` em arquivo, `scp`, extrair, comparar md5, depois
  `docker compose up -d --build` (backend e offers_bot) ou rebuild do site. Faça backup antes (`make backup`).
- Manutenção automática: limpeza semanal do Docker (`/etc/cron.weekly/limpeza-docker`), limite do journald, logs do Docker rotacionam (10 MB × 3), backup às 3h.
- O servidor de dev continua existindo para desenvolver e testar (porta 8765). Mudanças só chegam à produção quando você publica.

---

## 3. Backend e painel — `Boot-Telegram`

### O que tem
- **Dois módulos independentes** que só dividem banco, painel e contas:
  - **Ofertas** (`offers/`): vários bots por conta, cada um com token do Telegram e número de WhatsApp próprios. Busca por loja
    (`mercadolivre.py`, `shopee.py`, `amazon.py`, `tiktok.py`, `aliexpress.py`), `collector.py` aplica filtros e ranking, `runtime.py` agenda,
    `posting.py`/`telegram_bot.py`/`whatsapp.py` publicam, `post_template.py` monta o texto, `price_history.py` e `diversity.py` evitam repetição.
  - **Vendas** (`sales/`): bot próprio no Telegram, PIX pelo Mercado Pago, cupons, upsell, recuperação de PIX, funil por origem.
- **API do app**: `api/v1*.py`, contrato documentado em `docs/API.md` (a fonte de verdade para o app).
- **Planos**: `core/plans.py` (Grátis, Pro, Agência). O plano é da conta. Preços **provisórios** (hoje R$ 49 e R$ 129).
- **Painel por cliente (04/12/2026):** o painel web vive em `/admin/<código>/...`; o código é o Sqids do número da conta (`core/account_code.py`, alfabeto embaralhado pela SECRET_KEY). Tudo é feito no `admin/path_middleware.py`: tira o código na entrada, põe nos links e redirects de saída, e manda GET sem código para o endereço com código. Telas sem conta (login, esqueci a senha, cadastro) ficam sem código. É só discrição: a segurança continua sendo login + isolamento por conta. Desliga com `ADMIN_PATH_CODE=0`; os testes antigos rodam com ele desligado. API e app não mudam.
- **Pagamento dos planos (novo, 04/12/2026): InfinitePay**, só pelo site. `core/infinitepay.py`: o botão do plano abre o checkout (Pix/cartão); o aviso (webhook, sem assinatura) é sempre conferido em `payment_check`; cada pagamento vale 30 dias (`PLAN_PERIOD_DAYS`), **não renova sozinho** (a API não tem recorrência); vencido, a conta volta ao Grátis, entra normalmente e vê o aviso "Seu plano X acabou". Estorno só pelo app da InfinitePay (não há API); depois tirar o plano em `/admin/platform`. Falta o dono preencher `INFINITEPAY_HANDLE` no `.env` da VPS (sem isso o botão fica "Assinatura em breve").
  (compra, renovação, reembolso, cancelamento). Link de cada plano vem do `.env` (`PLAN_CHECKOUT_PRO`, `PLAN_CHECKOUT_AGENCIA`).
- **Configuração remota do app**: `core/app_config.py`, `GET /app/config` (versão mínima, aviso de manutenção, telas ligadas).
  Editável em `/admin/platform → Aplicativo`, sem publicar app novo.
- Outros: login com Google/Apple, 2FA, LGPD (`core/lgpd.py`), alertas e resumo diário (`core/alert_service.py`), auditoria.

### Trabalho recente (03–04/12/2026, **já em produção na VPS**)
- Limite de tentativas no login, 2FA, `/web-session`, link de entrada do app e esqueci a senha (mensagem igual para conta existente ou não).
- Nova tentativa + **disjuntor por loja** (`offers/resilience.py`): loja fora do ar não derruba o ciclo do bot.
- **Saúde**: `GET /api/v1/platform/health` e `/admin/platform/health` (só equipe), com aviso no Telegram.
- **Teste de contrato** com o app (`tests/test_app_contract.py`, snapshot em `tests/contract/`; para atualizar: `scripts/contract_snapshot.py`).
- **Teste de restauração do backup**: `make restore-check`.
- **Push FCM** (`core/push.py`, API HTTP v1): dormente até existir `FIREBASE_CREDENTIALS_FILE`. Alertas do dono continuam no Telegram.
- **AliExpress** (`offers/aliexpress.py`): só testada com respostas simuladas; nomes de campos vêm de fontes de terceiros. Com credenciais reais,
  use "Testar" em Lojas e APIs; ajustes ficam só nesse arquivo. KaBuM/Americanas (Awin/Admitad) e Magalu: sem API pública de busca, não feitos.
- **Onboarding** também no painel web; telas vazias, painel responsivo; login aceita "E-mail ou usuário"; limites de tentativas (`tests/test_rate_limits.py`).
- `manage.py create-admin` agora grava `account_id` (era erro de NotNull).
- Estado da suíte: **381 passam**, ruff limpo.

### Como rodar e operar
```bash
cp .env.example .env            # preencher; gerar chaves com: openssl rand -hex 32
docker compose up -d --build    # postgres, backend, telegram_bot, offers_bot, whatsapp, backup
make logs-backend | make logs-offers | make psql | make migrate | make test | make lint
make backup | make restore-check | make restore
```
- Painel de teste (dev): `http://10.10.0.111:8765/admin/`. **Produção:** `https://bot.salesstack.tech`.
- Documentos: `README.md` (técnico), `GUIA.md` (uso diário), `docs/API.md` (contrato), `ACESSOS.md` (**confidencial, só no servidor**).
- O `.env` do servidor de **dev** está com `APP_ENV=development` (ambiente de teste). O de produção está só na VPS.
- **Pendências do `.env` de produção:** `MP_WEBHOOK_SECRET` está com valor aleatório provisório (webhooks do Mercado Pago são rejeitados até pôr o real);
  falta `MP_ACCESS_TOKEN`, token do bot de vendas (serviço `telegram_bot` parado), SMTP, `GOOGLE_CLIENT_ID`/`APPLE_CLIENT_IDS`, Firebase.

### Banco de dados
PostgreSQL 16 em Docker, volume `telegram_postgres_data`, porta só em `127.0.0.1`. Tamanho pequeno é suficiente por enquanto.
Backup diário às 3h, 14 dias, em `./backups/` (o primeiro dump da VPS saiu com 849 bytes porque o banco estava vazio; rode `make restore-check` para validar). **Pendências:** copiar o backup para fora do servidor; limpar `promo_price_history`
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
- Publicação: `PUBLICAR.md`. Container nginx na porta `127.0.0.1:8081`, HTTPS pelo Nginx do host (`bootpromo.salesstack.tech`). Mídia em WebP/MP4/WebM leves (`public/media`, ≈1,5 MB; vídeo demo de 30 s em `scripts/video/`). Regra: nada de binários grandes no Git ou no banco. Opcional: GA4 e Meta Pixel por variável.
- **Já feito:** capturas reais do app, vídeo de 30 s, nota de garantia de 7 dias (`src/config/garantia.ts`, **confirmar a política**), seção de depoimentos pronta mas escondida (`testimonials.ts` vazio).
- **Pendências antes de anunciar:** `TODO` de `site.ts` (WhatsApp e e-mail de suporte, razão social, CNPJ); preços finais (R$ 49 / R$ 129 provisórios);
  depoimentos reais; `?plan=pro` só funciona quando o backend aceitar o parâmetro.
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
- O `apk/achadinho-pro.apk` (04/12/2026, aponta para `bot.salesstack.tech`) é assinado com **chave de teste**; para a Google Play é preciso criar a chave (`PUBLICAR.md`).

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
- **Nome do produto: ShotPromo** (04/12/2026; antes Achadinho Pro, e por um momento Pegue a Promo). Vale no site, painel, app e e-mails. O ID do pacote `br.com.raizdev.achadinhopro` e os nomes de pasta/repositório **não** mudam. Nada de personagens de desenho (Hanna-Barbera) no site: risco de direitos autorais. Pesquisar o nome no INPI antes de divulgar.
- ID do pacote `br.com.raizdev.achadinhopro`.
- Plano vendido **só pelo site (InfinitePay, o Kiwify foi removido)**; app sem compra, sem link de pagamento no iOS.
- Nenhuma conta de desenvolvedor ainda (nem Google Play nem Apple).
- Conta de revisão = conta admin existente (recomendado criar outra, sem superusuário, no plano Pro).
- Banco: só o Postgres em Docker; subir assim e trocar por um maior se pesar.

## 7. O que falta, em ordem sugerida
1. **Push** dos commits pelo VS Code: `app-boot` (APK novo) e `site-vendas-bot` (4 commits). `Boot-Telegram` já está sincronizado.
2. **Segurança da VPS:** trocar a senha do root (foi colada em chat), chave SSH, usuário `deploy`, desligar senha no SSH, atualizações automáticas, swap.
3. **Login com Google:** criar credenciais no Google Cloud, rodar `bash /root/nginx/configurar-google.sh` na VPS e pôr o Web client ID em
   `GOOGLE_SERVER_CLIENT_ID` (`config/prod.json`) e `GIDClientID` do iOS; regerar o APK.
4. **Bot de vendas:** token novo do @BotFather; `MP_ACCESS_TOKEN` e `MP_WEBHOOK_SECRET` reais; webhook do Mercado Pago apontando para `https://bot.salesstack.tech`; SMTP; compra de teste.
5. Dados legais do site, confirmar os 7 dias, depoimentos reais.
6. **Firebase** (ver `BUILDS.md` seção 7): `google-services.json` no app, chave de serviço no servidor; só então o push funciona.
7. Cópia do backup para fora do servidor, limpeza do histórico de preços, monitoramento de disponibilidade, `make restore-check` na VPS.
8. Teste em celular real (APK, painel mobile, vídeo, ícone da notificação) e **iOS em casa**: `git pull && ./tool/ios.sh` (login Google no iOS e push exigem passos extras).
9. Contas de loja, chave de assinatura Android, Sign in with Apple, enviar às lojas. Depois: subir `min_version` em `/admin/platform`.
10. Mais canais (Discord por webhook é o mais simples; Instagram exige aprovação da Meta); backend mandar chave fixa por passo do onboarding.

## 8. Notificações sem ferramentas pagas — plano (fase 2 FCM já implementada, dormente)

| Fase | O que | Custo | Observação |
|---|---|---|---|
| 1 | **Telegram** para o dono da conta (bot de avisos) + **e-mail** (`core/mailer.py`) | grátis | Já existe `alert_service` com vínculo do Telegram. Só falta ampliar os eventos. |
| 1 | **Central de avisos dentro do app** (sino com contador; o app consulta `GET /notifications`) | grátis | Funciona em Android e iOS sem nada externo. Só chega com o app aberto. |
| 2 | **Push de verdade** pelo FCM (Firebase Cloud Messaging) | grátis | O FCM não cobra. No iOS ele entrega via APNs, que exige a conta Apple paga que você já precisa para publicar. |
| 2 | **Web Push** (PWA, chaves VAPID, `pywebpush`) para o painel no navegador | grátis | Sem Firebase. Não serve para o app nativo. |

Eventos úteis: bot parou, token do Telegram revogado, WhatsApp desconectou, credencial de loja expirou, limite do plano atingido, comissão nova,
loja fora do ar (o disjuntor novo já sabe). Tabela nova só se necessário e pequena (`notifications`: conta, tipo, texto, lida, data) com limpeza de 30 dias.
