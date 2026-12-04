# Publicar nas lojas — checklist

Situação em 01/12/2026: **o dono ainda não tem conta de desenvolvedor em nenhuma das lojas.**

## 0. Antes de tudo (servidor de produção)

- [ ] Deploy do backend com o commit `abc807b` e `make migrate`.
- [ ] `.env` de produção:
  - `PUBLIC_BASE_URL=https://bot.salesstack.tech` (base do link do painel e dos Termos)
  - `APPLE_CLIENT_IDS=br.com.raizdev.achadinhopro`
  - `GOOGLE_CLIENT_ID` com o cliente **Web** e os IDs Android/iOS do Google na lista de audiências
  - opcionais: `APP_MIN_VERSION`, `APP_LATEST_VERSION`, `APP_STORE_ANDROID`, `APP_STORE_IOS`
- [ ] Em `/admin/platform → Aplicativo`, conferir versões, links das lojas e telas ligadas.
- [ ] `GOOGLE_SERVER_CLIENT_ID` em `config/prod.json` (o mesmo cliente Web).
- [ ] Servidor de teste: trocar `PUBLIC_BASE_URL=http://localhost:8000` por `http://10.10.0.111:8765` no `.env`
      e reiniciar; senão o Painel completo e os links dos Termos não abrem no celular.

## 1. Conta de demonstração (revisores)

Decisão do dono: usar a conta admin já existente.

⚠ **Recomendação:** crie uma conta separada (não superusuário) no plano Pro, com um bot e ofertas reais,
porque a conta admin vê tudo da plataforma e os revisores ficam com a senha. A senha vai **só** no
formulário da loja (App Review Information / Play Console → Acesso ao app), nunca no Git.

## 2. Google Play (US$ 25, uma vez)

1. [ ] Criar a conta em play.google.com/console (pessoa física ou CNPJ; conta pessoal nova exige
       teste fechado com 12 testadores por 14 dias antes da produção).
2. [ ] Gerar a chave de assinatura **fora do Git**:
   ```bash
   keytool -genkey -v -keystore ~/chaves/achadinho-upload.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
   ```
   e criar `android/key.properties` (no `.gitignore`):
   ```properties
   storePassword=...
   keyPassword=...
   keyAlias=upload
   storeFile=/home/<usuario>/chaves/achadinho-upload.jks
   ```
   Guarde o `.jks` e as senhas num cofre. Use a **Assinatura de apps do Google Play**.
3. [ ] Build:
   ```bash
   flutter build appbundle --flavor prod --release --dart-define-from-file=config/prod.json
   # build/app/outputs/bundle/prodRelease/app-prod-release.aab
   ```
4. [ ] Ficha da loja (textos abaixo), ícone 512 px (`assets/icon/icon.png`), imagem de destaque 1024×500,
       6 capturas de celular.
5. [ ] Segurança dos dados: preencher como a tela "Dados coletados" (seção 4).
6. [ ] Acesso ao app: e-mail e senha da conta de demonstração.
7. [ ] Classificação de conteúdo, público-alvo (18+), app de notícias: não, anúncios: não.
8. [ ] Exclusão de conta: informar o caminho (Menu → Minha conta → Excluir minha conta) e o link web
       `https://bot.salesstack.tech/admin/account`.
9. [ ] `targetSdk = 36` (já configurado; exigido desde 31/08/2026).

## 3. App Store (US$ 99 por ano)

1. [ ] Conta Apple Developer (pessoa física ou CNPJ com D-U-N-S).
2. [ ] Em Certificates, IDs & Profiles: App ID `br.com.raizdev.achadinhopro` com **Sign in with Apple** ligado.
3. [ ] Google no iOS: criar o cliente iOS no Google Cloud, colocar `GIDClientID` e o *reversed client ID*
       (URL scheme) no `ios/Runner/Info.plist`, e adicionar esse ID às audiências do servidor.
4. [ ] Gerar o `.ipa` (este servidor é Linux):
   - **Codemagic:** conecte o repositório, escolha Flutter, *Automatic code signing* com a chave de API do
     App Store Connect, comando `flutter build ipa --flavor prod --dart-define-from-file=config/prod.json`,
     publicar no TestFlight.
   - **GitHub Actions** (`runs-on: macos-latest`): `subosito/flutter-action`, importar certificado `.p12` e perfil
     dos *secrets*, rodar o mesmo comando, enviar com `xcrun altool`/`fastlane pilot`.
   - Ou um Mac com Xcode: `flutter build ipa ...` e Transporter.
   - Obs.: no iOS não existe sabor `dev`; o esquema padrão usa `config/prod.json`. Testes contra o servidor HTTP
     de teste ficam no Android.
5. [ ] App Privacy: igual à seção 4 (dados ligados à identidade, sem rastreamento).
6. [ ] App Review Information: conta de demonstração + nota: "Plans are purchased only on our website; the app does
       not sell anything and has no purchase links (guideline 3.1.3)."
7. [ ] Capturas 6,9" (1320×2868) e 6,5" — 6 telas: Início, Bots, Ofertas, Postar pelo link, Ganhos, Meu plano.

## 4. Dados coletados (App Privacy / Segurança dos dados)

| Dado | Coletado | Ligado à pessoa | Finalidade | Compartilhado p/ publicidade |
|---|---|---|---|---|
| Nome | sim | sim | funcionamento da conta | não |
| E-mail | sim | sim | conta, login | não |
| Telefone | sim | sim | conta | não |
| CPF ou CNPJ | sim | sim | nota fiscal | não |
| Rastreamento / anúncios / localização / câmera / contatos | não | — | — | — |

Criptografia em trânsito: sim (HTTPS). Exclusão: sim, dentro do app. Política: `https://bot.salesstack.tech/privacidade`.

## 5. Textos da loja

**Nome:** Achadinho Pro

**Descrição curta (até 80):**
Bots que postam ofertas da Shopee, Mercado Livre e Amazon com seu link.

**Descrição longa:**
O Achadinho Pro publica ofertas da Shopee, do Mercado Livre e da Amazon nos seus canais do Telegram e grupos do
WhatsApp, já com o seu link de afiliado. No app você acompanha tudo de onde estiver:

• Início: comissão de hoje, pedidos, ganho dos últimos 30 dias e posts das últimas 24 horas.
• Bots: veja se cada bot está funcionando, o que falta configurar, e ligue ou desligue com um toque.
• Ofertas: escolha o que publicar ou descartar, veja a fila e o que já saiu.
• Postar pelo link: cole o link de um produto, veja a prévia e publique na hora.
• Ganhos: totais por período, gráfico por dia e os produtos que mais renderam.
• Painel completo: todas as configurações do site, sem sair do app.

Use a mesma conta do site: o que você muda no app aparece no site, e vice-versa.
Para criar ou mudar de plano, acesse sua conta pelo site.

## 5b. Notificações push

Opcional na v1. O app já tem o código (dormente). Para ligar, siga **BUILDS.md → seção 7** (Firebase grátis para Android;
no iOS precisa da conta Apple paga, chave APNs, `GoogleService-Info.plist` e a capability Push). Antes de enviar às lojas com push,
atualize "Dados coletados" (token de notificação do aparelho, ligado à conta, só para avisos) e, no Google Play, a declaração de
permissão `POST_NOTIFICATIONS` (nenhum formulário extra, só a Segurança dos dados).

## 6. Antes de cada envio

- [ ] `flutter analyze` e `flutter test` sem erros.
- [ ] Conferir de novo as regras de pagamento no Brasil (README → Pagamento).
- [ ] Subir `version:` no `pubspec.yaml` (ex.: `1.0.1+2`) e, se for obrigatório atualizar, o `min_version` no painel.
