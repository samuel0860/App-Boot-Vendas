# Paridade site × app

Cada tela ou função do painel e como ela existe no app.
**Nativa** = tela do app · **WebView** = "Painel completo" (já logado) · **Não existe** = ainda não tem no app.

Atualizado em 01/12/2026 (app 1.0.0): tudo o que o cliente usa no site tem tela nativa.

## Processo quando o site ganhar algo novo

1. A função ganha endpoint na API (`Boot-Telegram/api/v1.py`).
2. O endpoint entra no `Boot-Telegram/docs/API.md`.
3. A função ganha tela nativa no app (e um modelo + teste em `test/`).
4. **Até lá**, ela fica disponível pelo Painel completo — se for uma página nova importante, coloque no
   `web_menu` do `/app/config` (`core/app_config.py` no backend) para aparecer em Menu → "No painel".
5. Atualize esta tabela.

## Tabela

| Site (painel) | Caminho | App | Tela |
|---|---|---|---|
| Entrar (e-mail e senha, 2FA), Google, Apple | `/admin/login` | **Nativa** | Entrar |
| Esqueci minha senha | `/admin/forgot` | **Nativa** (pedido) | a troca é feita pelo link do e-mail |
| Criar conta / completar cadastro / novos termos | `/admin/signup`, `/admin/welcome` | **Nativa** | Criar conta, Complete seu cadastro |
| Início (dashboard) | `/admin/` | **Nativa** | Início |
| Central de bots, criar bot, pausar/retomar todos | `/admin/offers/bots` | **Nativa** | Bots |
| Bot: visão geral, fluxo, testar lojas, buscar agora | `/admin/offers/bots/{id}` | **Nativa** | Bot → Visão geral |
| Bot: busca, lojas, filtros, horários | `/admin/offers/bots/{id}?tab=busca` | **Nativa** | Bot → Busca |
| Bot: modelo do post (com prévia) | `/admin/offers/bots/{id}` | **Nativa** | Bot → Post |
| Bot: token do Telegram e canais | `/admin/offers/bots/{id}` | **Nativa** | Bot → Telegram |
| Bot: WhatsApp (QR Code, grupos, ritmo, teste, aquecimento) | `/admin/offers/bots/{id}` | **Nativa** | Bot → WhatsApp |
| Bot: renomear, copiar, excluir | `/admin/offers/bots/{id}` | **Nativa** | Bot → Geral |
| Ofertas (aguardando, fila, publicadas, falhas, descartadas), publicar, descartar, restaurar, editar | `/admin/offers` | **Nativa** | Ofertas |
| Postar pelo link | `/admin/offers` | **Nativa** | Ofertas → Postar pelo link |
| Lojas e APIs (Shopee, ML, Amazon, TikTok, AliExpress), testar, conectar | `/admin/offers/settings` | **Nativa** | Menu → Lojas e APIs |
| Estatísticas + relatório da Shopee | `/admin/offers/stats` | **Nativa** | Menu → Estatísticas |
| Financeiro | `/admin/finance` | **Nativa** | Ganhos |
| Bot de vendas (token, Mercado Pago, suporte) | `/admin/sales-bot` | **Nativa** | Menu → Vendas |
| Conteúdos, planos do bot, categorias, cupons | `/admin/products`, `/admin/plans`, `/admin/categories`, `/admin/coupons` | **Nativa** | Vendas |
| Pedidos, transações, assinaturas (encerrar acesso) | `/admin/orders`, `/admin/payments`, `/admin/subscriptions` | **Nativa** | Vendas |
| Clientes do bot (buscar, bloquear, anonimizar) | `/admin/users` | **Nativa** | Vendas → Clientes |
| Funil por origem | `/admin/funnel` | **Nativa** | Vendas → Funil |
| Histórico | `/admin/logs` | **Nativa** | Menu → Histórico |
| Minha conta: dados, senha, 2FA, Google, Telegram, alertas | `/admin/account` | **Nativa** | Minha conta, Segurança e dados |
| Aparelhos, baixar dados, excluir conta | `/admin/account` | **Nativa** | Minha conta |
| Acessos da conta | `/admin/admins` | **Nativa** | Segurança e dados → Acessos |
| Meu plano | `/admin/billing` | **Nativa** (consulta) | sem venda no app (README → Pagamento) |
| Mudar de plano / pagar | `/admin/billing` → InfinitePay | **Não existe** | de propósito: regra das lojas |
| Guia rápido | `/admin/ajuda` | WebView | Menu → Guia rápido |
| Webhooks, assinaturas e clientes da plataforma (equipe) | `/admin/webhooks`, `/admin/platform`... | WebView | só para a equipe da plataforma |
| Notificações push | — | **Nativa (dormente)** | código pronto: liga com `google-services.json` + o servidor enviando (BUILDS.md §7). Minha conta → Notificações |

Rótulos que ainda estão fixos no app (a API não manda): "Modo", "Ordem das ofertas" e "Ordenar por" na aba Busca do bot,
e os contadores do resultado de "Buscar agora". Próximo passo: o backend mandar esses rótulos em `/bots/options`.

## Limitações conhecidas do WebView

- Envio de arquivo (upload de imagem) dentro do Painel completo no Android pode não abrir o seletor de arquivos.
  Se o painel precisar, use o site no navegador ou peça a tela nativa.
- Se a sessão do painel expirar dentro do WebView, toque em **Recarregar** (gera um novo login automático).

## Visual (igual ao site de vendas e ao painel)

- Paleta: azul `#0131cd`, azul-escuro `#00165e`, azul-noite `#000b33`, limão `#b9fc01`. As cores ficam em `lib/core/theme.dart`
  (`AppTheme.azul`, `azulEscuro`, `azulNoite`, `limao`). Mudou a cor no painel (`static/css/admin.css`)? Mude aqui também.
- Modo escuro = azul vivo com cartões em azul mais claro e destaque limão; modo claro = fundo branco-azulado, barra azul.
- Botão principal: pílula limão com texto azul-noite. Fontes: Sora (títulos) e Inter (texto), em `assets/fonts/` (a mesma do painel).
- Logos de verdade do Telegram e do WhatsApp: `BrandIcon` (`lib/widgets/brand.dart`, SVGs em `assets/brands/`).
- Fluxo do bot com fundo preto (como no site): `BotFlowChart` usa um tema escuro próprio.
- Ícone do app: quadrado azul com a etiqueta limão (`assets/icon/icon.svg`, igual ao favicon do painel).
  Para gerar de novo: `flutter test tool/render_icons_test.dart`, `dart run flutter_launcher_icons`, `dart run flutter_native_splash:create`.

## Início, plano, tema e guia (igual ao site, sem mandar para o site)

- **Início**: cartão de boas-vindas com o nome ("Olá, Samuel"), atalhos (Novo bot, Ofertas, Postar link, Guia) e cartões de número
  só nas cores da paleta (`PaletteTile` em `lib/widgets/cards.dart`). O nome vem de `me.account.name` (`firstName()` em `home_screen.dart`).
- **Meu plano**: cartão do plano atual com uso do dia e comparação dos planos (Pro = "Mais escolhido"). Sem botão de assinar e sem link
  para o site (regra das lojas). Mostra "Assinatura em breve", como o site.
- **Tema claro/escuro**: botão lua/sol no Início e "Aparência" no Menu (Claro, Escuro, Auto). Padrão claro, como o site.
  Fica guardado no aparelho (`lib/core/theme_mode.dart`).
- **Guia rápido** é tela do app (`/help`); "Painel completo" e a lista "No painel" saíram do Menu. O WebView só abre como
  reserva quando uma tela nativa é desligada pela configuração remota.
- Se mudar o texto do guia no site (`templates/admin/help.html`), mude também `lib/features/help/help_screen.dart`.

## Início separado em Promoções e Bot de vendas (03/12/2026)
- Painel e app: o Início tem duas áreas, "Promoções e afiliados" (comissão, posts, bots) e "Bot de vendas (X1 no Telegram)" (vendas em 30 dias e clientes, só aparece se houver vendas ou clientes). "Comissão em 30 dias" não soma mais as vendas do bot.

## Onboarding guiado (Início)

- Cartão "Faltam X de N" no Início (`lib/features/home/onboarding.dart`): usa só o checklist `setup` do bot mais adiantado
  (`GET /bots`, passos obrigatórios). Sem bot, mostra "Criar seu primeiro bot" + os passos fixos. Some quando algum bot está pronto.
- O destino de cada passo é deduzido do **texto** do passo (token/canal → aba Telegram, loja → Lojas e APIs, resto → bot).
  Falta no backend: mandar uma chave estável por passo (ex.: `key: "telegram_token"`/`"store"`) em `bots[].setup.steps`
  para o app não depender do texto. Enquanto isso, mudar o texto no servidor pode mudar o destino.

## Nova loja: AliExpress (04/12/2026)
- Backend já entrega (campos novos, nada removido): `GET /stores` ganha o item `aliexpress` (campos `aliexpress_app_key`,
  `aliexpress_app_secret` secreto, `aliexpress_tracking_id`; ícone `package`); `GET /bots/options` ganha `stores[].key="aliexpress"` e
  `sorts.aliexpress`; `bots[].search` ganha `stores.aliexpress`, `aliexpress_keywords`, `aliexpress_sort`.
- O app precisa só tratar a chave nova de forma genérica: listar o cartão da loja, o interruptor "AliExpress" na aba Busca e filtros,
  o campo de palavras-chave e o seletor de ordenação (`orders`, `commission`, `relevance`, `price_asc`, `price_desc`), e o selo da loja
  nas ofertas (`platform="aliexpress"`). Se o app tiver lista fixa de lojas/selos, acrescentar `aliexpress`.
- Aviso: a integração foi testada só com respostas simuladas; mostrar o resultado do "Testar" sem esconder erros.
