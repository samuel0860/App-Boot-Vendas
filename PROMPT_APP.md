# Prompt — App Achadinho Pro (Flutter) para Play Store e App Store

> Cole este texto no Claude Code aberto na pasta `/srv/apps/sa/app-boot`.

---

Você vai criar o aplicativo **Achadinho Pro** em **Flutter + Dart**, para **Android (Google Play)** e **iOS (App Store)**,
nesta pasta (`/srv/apps/sa/app-boot`, que está vazia).

## 1. Contexto

O Achadinho Pro é um SaaS para afiliados:
- bots publicam ofertas da Shopee, do Mercado Livre e da Amazon nos canais do Telegram e nos grupos do WhatsApp do cliente, com o link de afiliado dele;
- um bot de vendas por PIX (plano pago);
- o cliente assina o plano pela Kiwify (planos Grátis, Pro e Agência).

O site e o backend já existem e estão no ar:

| | |
|---|---|
| Backend (FastAPI + PostgreSQL) | `/srv/apps/sa/Boot-Telegram` |
| **Contrato da API do app** | `/srv/apps/sa/Boot-Telegram/docs/API.md` (leia inteiro antes de começar) |
| Código da API | `/srv/apps/sa/Boot-Telegram/api/v1.py` e `api/deps.py` |
| Produção | `https://bot.salesstack.tech` (API em `/api/v1`) |
| Teste | `http://10.10.0.111:8765` (API em `/api/v1`, documentação interativa em `/docs`) |
| Identidade visual | `Boot-Telegram/static/css/admin.css` (cores), `static/pwa/icon.svg` (ícone) |

O app **não tem banco próprio**. Ele usa a mesma conta e os mesmos dados do site, pela API: o que muda no app aparece no site, e vice-versa. O plano é da conta: quem assinou no site já entra no app com o plano.

## 2. Regra principal: tudo que existir no site precisa existir no app

O dono quer que **toda atualização do site chegue ao app**. Para isso, siga as cinco regras abaixo, nesta ordem.

1. **Uma fonte de verdade só.** Todo dado, número, texto de limite, preço e lista de planos vem da API (`/me`, `/plans`, `/dashboard`…). Nada fica escrito fixo no app: nem preço, nem limite de posts, nem nome de plano, nem lista de lojas.
2. **Telas nativas** para o que o cliente usa todo dia (seção 4).
3. **Tela "Painel completo"** (WebView do próprio painel, já logado). Ela cobre tudo o que ainda não tem tela nativa. Assim, qualquer novidade do site aparece no app **no mesmo dia, sem publicar versão nova**. Regras:
   - só abre páginas do próprio domínio;
   - links externos abrem no navegador (`url_launcher`);
   - o login é automático (veja o endpoint `web-session` na seção 6);
   - o painel web já funciona bem no celular.
4. **Configuração remota** (`GET /api/v1/app/config`, seção 6):
   - versão mínima, que força a atualização;
   - aviso de manutenção;
   - chaves para ligar e desligar telas nativas;
   - quais menus abrem no WebView.
5. **Processo de paridade.** Mantenha o arquivo `PARIDADE.md`: uma tabela com cada tela ou função do site e como ela existe no app (nativa, WebView ou ainda não existe). Toda vez que o site ganhar algo novo, nesta ordem:
   1. a função ganha endpoint na API;
   2. o endpoint entra no `docs/API.md`;
   3. a função ganha tela nativa no app;
   4. até lá, ela fica disponível pelo "Painel completo".

**Não faça o app só como WebView.** A Apple recusa apps que são só um site embrulhado (diretriz 4.2). O núcleo precisa ser nativo.

## 3. Tecnologia

- **Base:** Flutter estável mais recente e Dart 3, com null safety. Rodar `flutter analyze` sem avisos.
- **Estado e navegação:** `flutter_riverpod` para o estado e `go_router` para as rotas, com redirecionamento por login e por cadastro incompleto.
- **Rede:** `dio`, com interceptador para três coisas:
  - colocar `Authorization: Bearer ap_...` em toda chamada;
  - tratar `401`: apagar o token e ir para o login;
  - tratar `403 signup_required`: ir para "Complete seu cadastro".
- **Dados e erros:**
  - modelos imutáveis com `freezed` e `json_serializable`;
  - dinheiro com o pacote `decimal`, nunca `double`, porque a API manda `"14.30"` como texto;
  - erros da API no formato `{"detail": {"message", "code"}}`: o app decide pelo `code` e mostra o `message`.
- **Pacotes:**
  - armazenamento: `flutter_secure_storage` (token);
  - login: `google_sign_in`, `sign_in_with_apple`;
  - telas e links: `webview_flutter`, `url_launcher`;
  - formatação: `intl` (pt_BR: R$, datas `dd/MM`, fuso America/Sao_Paulo);
  - imagens: `cached_network_image`;
  - versão: `package_info_plus`;
  - gráficos: `fl_chart`.
- **Ambientes:** `--dart-define=API_BASE_URL=...` com dois sabores, `dev` (servidor de teste) e `prod` (`https://bot.salesstack.tech`).
- **Identificadores e textos:**
  - pacote e bundle: `br.com.raizdev.achadinhopro`. **Confirme com o dono antes de criar o projeto**, porque não dá para trocar depois de publicar;
  - nome do app: **Achadinho Pro**;
  - todos os textos em **português do Brasil**, simples, para quem não é técnico.
- **Visual:** o mesmo do site.
  - cores do tema claro:
    - primária `#5B47F5`, com hover `#4A36E3`;
    - fundo `#F4F5FB`, superfície `#FFFFFF`, texto `#111827`;
    - sucesso `#16A34A`, aviso `#D97706`, erro `#DC2626`;
  - **modo escuro preto**: fundo `#050505`, superfícies `#111111` e `#181818`. Nada de azulado;
  - cantos de 10 a 14 px;
  - ícone igual ao `static/pwa/icon.svg` (etiqueta de preço inclinada sobre um degradê roxo). Gere os ícones com `flutter_launcher_icons` e a tela de abertura com `flutter_native_splash`.

## 4. Telas nativas (versão 1)

1. **Entrar:**
   - e-mail e senha (o campo se chama **E-mail**, não "Usuário");
   - Entrar com Google;
   - Entrar com Apple (no iOS);
   - código de 6 dígitos quando vier `2fa_required`.
   - Na mesma tela, os links "Esqueci minha senha" (`POST /auth/forgot`) e "Criar conta".
2. **Criar conta:** nome, e-mail, celular, CPF ou CNPJ, senha e aceite dos Termos e da Política, com os links de `terms_url` e `privacy_url`. Valide o CPF/CNPJ no app (dígitos verificadores) antes de enviar.
3. **Complete seu cadastro:** quando `signup.missing` não estiver vazio, peça **só** os campos que faltam (seção "Cadastro e aceite" do `API.md`).
4. **Início (Dashboard):**
   - blocos coloridos: comissão hoje, pedidos hoje, ganho em 30 dias, posts em 24h e bots ligados;
   - gráfico de ganhos por dia;
   - aviso do plano Grátis: "X de 3 posts hoje", com barra de uso e o botão **Ver planos** bem visível.
5. **Bots:** cartões com a situação de cada bot (`level`: ok, warn, off ou setup) e os problemas, mais um botão para ligar e desligar. Para configurar, abra a página do bot no Painel completo.
6. **Ofertas:**
   - abas Aguardando, Na fila, Publicadas e Falhas;
   - em cada oferta: foto, preço, desconto e os botões publicar e descartar;
   - **Postar pelo link**: colar o link, ver a prévia e publicar.
7. **Ganhos (Financeiro):** períodos Hoje, 7 dias, 30 dias, Este mês e 90 dias; totais, gráfico e os produtos que mais renderam.
8. **Meu plano:** plano atual, uso de hoje e comparação dos planos, tudo vindo de `GET /plans`. Respeite a regra de pagamento da seção 7.
9. **Minha conta:**
   - seus dados (CPF mascarado);
   - aparelhos conectados, com a opção de desconectar;
   - baixar meus dados (`/account/export`);
   - Termos e Política;
   - **Excluir minha conta** (obrigatório nas duas lojas);
   - Sair.
10. **Painel completo** (WebView): abre o painel já logado, na página pedida, e cobre todo o resto do site:
    - lojas e APIs;
    - configurar bot (fluxo, filtros e modelo do post);
    - bot de vendas;
    - estatísticas;
    - Guia rápido (`/admin/ajuda`).
11. **Navegação:** barra inferior com Início, Bots, Ofertas, Ganhos e Menu, igual à do painel no celular. O Menu leva a Meu plano, Guia rápido, Minha conta e Painel completo.

Estados obrigatórios em toda tela: carregando (skeleton), vazio (com uma frase do que fazer), erro (com "Tentar de novo"), sem internet e puxar para atualizar.

## 5. Segurança e LGPD

- O token só fica no `flutter_secure_storage`. Nunca vai para log, analytics ou relatório de erro.
- **HTTPS obrigatório em produção.** HTTP só é permitido no sabor `dev`.
- Não guarde CPF, CNPJ nem senha no aparelho.
- O WebView aceita só o domínio do app e não pode executar nada vindo de outro domínio.
- Crie a página "Dados coletados" para preencher a App Privacy da Apple e a Segurança dos dados do Google Play:
  - dados coletados: nome, e-mail, telefone, CPF ou CNPJ;
  - finalidade: conta e nota fiscal;
  - dados não compartilhados para publicidade.

## 6. O que precisa ser criado no backend (`/srv/apps/sa/Boot-Telegram`)

A API atual ainda não tem estes endpoints. Crie-os no backend, seguindo as regras daquele repositório:
- **isolamento por conta:** tudo dentro de `core/tenancy`, com testes provando que uma conta não vê dados de outra;
- **sem script nem estilo inline no HTML**: a política de segurança (CSP) bloqueia;
- **testes:** rodar `ruff check . && pytest -q`;
- **documentação:** documentar no `docs/API.md`.

Endpoints:
1. `GET /api/v1/app/config`, público: `min_version`, `latest_version`, `store_urls`, `maintenance_message`, `features{}` e `web_menu[]` (os itens do menu que abrem o WebView, com título, ícone e caminho). Assim o menu do app muda pelo servidor, sem versão nova.
2. `POST /api/v1/web-session`: troca o token do app por um link de entrada de uso único, que vale 60 segundos, para abrir o painel já logado no WebView (`/admin/app-login?t=...` cria a sessão e redireciona para `next`). Regras:
   - aceite só caminhos `/admin/...` em `next`;
   - o link não pode ser usado duas vezes;
   - registre na auditoria.
3. `POST /api/v1/account/delete-request`, com a senha, e `.../cancel`: o mesmo que o site já faz em `admin/views/lgpd.py` (`/admin/account/delete-request`).
4. `POST /api/v1/auth/apple`: Entrar com Apple. Valide o `identity_token` com as chaves públicas da Apple, do mesmo jeito que `core/google_auth.py` faz com o Google. A Apple **exige** essa opção no iOS quando o app oferece login com Google (diretriz 4.8).
5. Opcional (fase 3): notificações push (FCM/APNs), com `POST /api/v1/devices/push-token`. Avisos:
   - venda;
   - limite de posts atingido;
   - bot parado;
   - WhatsApp desconectado.

Não mude o formato dos endpoints que já existem: o site depende deles.

## 7. Regras das lojas (o que costuma reprovar)

- **Pagamento:**
  - a versão 1 **não vende plano dentro do app**: não mostra o botão de assinar com link para a Kiwify. As duas lojas exigem a cobrança delas (In-App Purchase / Google Play Billing) para assinaturas digitais compradas no app;
  - mostre o plano atual, os limites e a frase "Para mudar de plano, acesse sua conta pelo site", **sem link no iOS**;
  - antes de enviar, **confirme as regras atuais** de cada loja para o Brasil e me avise se algo mudou;
  - deixe a decisão (IAP ou só pelo site) registrada no `README.md`.
- **Excluir conta:** precisa estar dentro do app (Apple 5.1.1(v) e política do Google Play).
- **Entrar com Apple:** obrigatório no iOS quando existe login com Google.
- **Conta de demonstração** para os revisores: e-mail e senha no plano Pro, com um bot e ofertas de exemplo. Peça ao dono para criar; não escreva dados falsos no banco de produção.
- **Links obrigatórios:** Política de Privacidade (`https://bot.salesstack.tech/privacidade`) e Termos (`/termos`).
- **Android:** `targetSdk` exigido pelo Google Play no ano atual.
- **Assinatura e chaves:** a chave de assinatura (keystore) e o arquivo `key.properties` **nunca** entram no Git.
- **iOS:** só pede permissões que usa (nada de câmera ou localização sem motivo).

## 8. Fases e entregas

1. **Fase 1, base:**
   - projeto criado e tema claro/escuro;
   - camada de API com modelos de todos os endpoints do `API.md`;
   - login, criar conta, completar cadastro, sair;
   - testes de unidade dos modelos e da camada de API (respostas falsas).
2. **Fase 2, núcleo:** Início, Bots, Ofertas, Postar pelo link, Ganhos, Meu plano e Minha conta. Inclui os endpoints novos do backend: `app/config`, `web-session`, `delete-request` e `auth/apple`. Ao final, o Painel completo funciona.
3. **Fase 3, lojas:**
   - ícones e splash;
   - notificações push;
   - textos e imagens das lojas (descrição curta e longa, 6 capturas de tela de celular);
   - build `appbundle` (Android) e `ipa` (iOS);
   - checklist de envio para cada loja no `PUBLICAR.md`.

Ao terminar cada fase:
- `flutter analyze` e `flutter test` passando;
- rodar o app contra o servidor de teste e conferir as telas no celular (largura de 360 a 430 px, claro e escuro);
- atualizar o `PARIDADE.md`;
- resumir para o dono, em português simples, o que funciona e o que falta.

## 9. Regras de trabalho

- **Git:** `git init` nesta pasta, com um commit por etapa concluída e mensagens em português. Commits direto na `main`, **sem** a linha `Co-Authored-By`.
- **Nunca no Git:** `.env`, keystore, `key.properties`, `google-services.json` e `GoogleService-Info.plist` com dados reais. Use `.gitignore`.
- **Nada de dados falsos no banco de produção.**
- **Perguntas ao dono** só para o que é decisão dele:
  - ID do pacote;
  - contas de desenvolvedor (Google Play, US$ 25 uma vez; Apple Developer, US$ 99 por ano);
  - conta de demonstração;
  - IAP ou venda só pelo site.

  O resto, decida e explique.
- **Para publicar no iOS** é preciso um Mac com Xcode, ou um serviço de build na nuvem (Codemagic ou GitHub Actions com macOS). Este servidor é Linux: deixe o projeto pronto e explique o caminho para gerar o `.ipa`.
