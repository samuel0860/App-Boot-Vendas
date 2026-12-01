# Paridade site × app

Cada tela ou função do painel e como ela existe no app.
**Nativa** = tela do app · **WebView** = "Painel completo" (já logado) · **Não existe** = ainda não tem no app.

Atualizado em 01/12/2026 (app 1.0.0).

## Processo quando o site ganhar algo novo

1. A função ganha endpoint na API (`Boot-Telegram/api/v1.py`).
2. O endpoint entra no `Boot-Telegram/docs/API.md`.
3. A função ganha tela nativa no app (e um modelo + teste em `test/`).
4. **Até lá**, ela fica disponível pelo Painel completo — se for uma página nova importante, coloque no
   `web_menu` do `/app/config` (`core/app_config.py` no backend) para aparecer em Menu → "No painel".
5. Atualize esta tabela.

## Tabela

| Site (painel) | Caminho | App | Como |
|---|---|---|---|
| Entrar (e-mail e senha, 2FA) | `/admin/login` | **Nativa** | Entrar · código de 6 dígitos |
| Entrar com Google | `/admin/login/google` | **Nativa** | precisa do `GOOGLE_SERVER_CLIENT_ID` |
| Entrar com Apple | — (só app) | **Nativa** (iOS) | `POST /auth/apple` |
| Esqueci minha senha | `/admin/forgot` | **Nativa** (pedido) | a troca da senha é feita no site, pelo link do e-mail |
| Criar conta | `/admin/signup` | **Nativa** | e-mail/senha, Google ou Apple |
| Complete seu cadastro / novos termos | `/admin/welcome` | **Nativa** | pede só o que falta |
| Início (dashboard) | `/admin/` | **Nativa** | blocos, gráfico, aviso do plano |
| Central de bots | `/admin/offers/bots` | **Nativa** | situação, problemas, ligar/desligar |
| Configurar bot (fluxo, filtros, modelo do post, destinos) | `/admin/offers/bots/{id}` | WebView | botão "Configurar" no cartão |
| Ofertas (aguardando, fila, publicadas, falhas) | `/admin/offers` | **Nativa** | publicar e descartar |
| Ofertas descartadas | `/admin/offers` | WebView | API já aceita `status=discarded`; sem aba no app |
| Postar pelo link | `/admin/offers` | **Nativa** | prévia + publicar |
| Lojas e APIs (Shopee, ML, Amazon, TikTok) | `/admin/offers/settings` | WebView | Menu → No painel |
| Estatísticas | `/admin/offers/stats` | WebView | Menu → No painel |
| Financeiro | `/admin/finance` | **Nativa** | 5 períodos, totais, gráfico, produtos, lojas |
| Bot de vendas (PIX) | `/admin/sales-bot` | WebView | Menu → No painel |
| Pedidos e vendas | `/admin/orders` | WebView | Menu → No painel |
| Cupons | `/admin/coupons` | WebView | Menu → No painel |
| Produtos / planos do bot de vendas | `/admin/products`, `/admin/plans` | WebView | pelo Painel completo |
| Clientes do bot de vendas | `/admin/users` | WebView | pelo Painel completo |
| Histórico / logs | `/admin/logs` | WebView | Menu → No painel |
| Meu plano | `/admin/billing` | **Nativa** (só consulta) | sem venda no app (README → Pagamento) |
| Mudar de plano / pagar | `/admin/billing` → Kiwify | **Não existe** | de propósito: regra das lojas |
| Minha conta: dados | `/admin/account` | **Nativa** | CPF/CNPJ e celular mascarados |
| Minha conta: trocar senha, e-mail, 2FA, ligar Google | `/admin/account` | WebView | Menu → No painel → Minha conta no site |
| Aparelhos conectados | `/admin/account` | **Nativa** | desconectar |
| Baixar meus dados | `/admin/account/export` | **Nativa** | compartilha o JSON |
| Excluir conta / cancelar pedido | `/admin/account/delete-request` | **Nativa** | exigido pelas lojas |
| Termos e Privacidade | `/termos`, `/privacidade` | **Nativa** (link) | abre no navegador |
| Guia rápido | `/admin/ajuda` | WebView | Menu → Guia rápido |
| Funil, webhooks, assinaturas, plataforma (equipe) | `/admin/funnel`, `/admin/webhooks`, `/admin/subscriptions`, `/admin/platform` | WebView | pelo Painel completo |
| Notificações push | — | **Não existe** | fase 3 (precisa de Firebase/APNs) |

## Limitações conhecidas do WebView

- Envio de arquivo (upload de imagem) dentro do Painel completo no Android pode não abrir o seletor de arquivos.
  Se o painel precisar, use o site no navegador ou peça a tela nativa.
- Se a sessão do painel expirar dentro do WebView, toque em **Recarregar** (gera um novo login automático).
