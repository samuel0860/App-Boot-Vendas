# Builds e como rodar o projeto

App Flutter (3.44 / Dart 3.12). Pacote/bundle: `br.com.raizdev.achadinhopro`. Repositório:
`https://github.com/samuel0860/App-Boot-Vendas.git`

---

## 1. iOS — clonar e rodar em um comando (Mac)

Pré-requisitos (uma vez só, no Mac):

1. **Xcode** pela App Store (abra uma vez e aceite a licença).
2. **Flutter**: `brew install --cask flutter` (precisa ser 3.44 ou mais novo; confira com `flutter --version`).
3. **Homebrew** (https://brew.sh) — o script usa para instalar o CocoaPods.

Depois:

```bash
git clone https://github.com/samuel0860/App-Boot-Vendas.git
cd App-Boot-Vendas
./tool/ios.sh
```

Esse comando instala o CocoaPods se faltar, roda `flutter pub get`, `pod install`, abre o **Simulador do iPhone**
e roda o app ligado ao site de produção (`https://bot.salesstack.tech`). Entre com a mesma conta do site.

Outros modos do mesmo script:

| Comando | O que faz |
|---|---|
| `./tool/ios.sh` ou `./tool/ios.sh sim` | Roda no simulador |
| `./tool/ios.sh device` | Roda (release) no iPhone ligado por cabo |
| `./tool/ios.sh ipa` | Gera o `.ipa` em `build/ios/ipa/` |
| `./tool/ios.sh doctor` | Só confere o ambiente (`flutter doctor -v`) |

### Limites do iOS (leia antes de reclamar do erro)

- **Simulador** não precisa de conta Apple. É o caminho certo para testar hoje.
- **iPhone real** exige assinatura. Abra `ios/Runner.xcworkspace` no Xcode → Runner → *Signing & Capabilities* →
  escolha seu *Team*. O app usa **Sign in with Apple** (`Runner.entitlements`), que **só funciona com conta
  Apple Developer paga (US$ 99/ano)**. Com conta gratuita, remova a capability no Xcode só para testar.
- **`.ipa` / TestFlight / App Store**: conta paga + App ID `br.com.raizdev.achadinhopro` criado no portal da Apple.
  O dono ainda não tem a conta (veja `PUBLICAR.md`, seção 3).
- No iOS **não existe o sabor `dev`**: o script usa sempre `config/prod.json`. O servidor de teste
  (`http://10.10.0.111:8765`) é rede interna e só é acessível pelo Android na rede da empresa — de casa, use produção.
- Login com Google no iOS fica desligado enquanto `GOOGLE_SERVER_CLIENT_ID` estiver vazio em `config/prod.json`
  (e falta o `GIDClientID` no `Info.plist`).

### Se der erro

| Erro | Solução |
|---|---|
| `CocoaPods not installed` / falha no `pod install` | `brew install cocoapods`, depois `cd ios && pod repo update && pod install` |
| `No valid code signing` | Escolha o Team no Xcode (acima) ou use o simulador |
| `Xcode installation is incomplete` | `sudo xcode-select -s /Applications/Xcode.app/Contents/Developer && sudo xcodebuild -runFirstLaunch` |
| Erro estranho depois de trocar de versão | `flutter clean && ./tool/ios.sh` |
| Simulador não abre | `open -a Simulator`, escolha um iPhone e rode de novo |

---

## 2. Rodar em desenvolvimento (qualquer sistema)

```bash
flutter pub get
# só se mexer nos modelos (*.freezed.dart / *.g.dart já estão no Git):
dart run build_runner build --delete-conflicting-outputs

# servidor de teste (HTTP liberado só aqui, rede interna)
flutter run --flavor dev  --dart-define-from-file=config/dev.json

# produção (só HTTPS)
flutter run --flavor prod --dart-define-from-file=config/prod.json
```

| Arquivo | Define |
|---|---|
| `config/dev.json` | `FLAVOR=dev`, `API_BASE_URL=http://10.10.0.111:8765` |
| `config/prod.json` | `FLAVOR=prod`, `API_BASE_URL=https://bot.salesstack.tech` |
| `config/web.json` | build para navegador (sem URL; usa `tool/serve_web.py`) |

No Android o sabor `dev` instala como **"Achadinho Teste"**, ao lado do app de produção.

## 3. Verificação

```bash
flutter analyze    # sem avisos
flutter test       # modelos, API, validações, rotas
```

## 4. Gerar builds

### Android — APK (instalar direto no celular)

```bash
flutter build apk --flavor prod --release --dart-define-from-file=config/prod.json
# saída: build/app/outputs/flutter-apk/app-prod-release.apk
```

O APK de teste fica em `apk/achadinho-pro-1.0.0.apk` (veja `apk/LEIA.md`). Está assinado com chave de teste:
desinstale antes de instalar a versão da Google Play.

### Android — AAB (Google Play)

```bash
flutter build appbundle --flavor prod --release --dart-define-from-file=config/prod.json
# saída: build/app/outputs/bundle/prodRelease/app-prod-release.aab
```

Precisa do `android/key.properties` + `.jks` (fora do Git). Passo a passo em `PUBLICAR.md`, seção 2.

### iOS — IPA (App Store / TestFlight) — só em Mac

```bash
flutter build ipa --release --dart-define-from-file=config/prod.json
# saída: build/ios/ipa/*.ipa  → enviar pelo app Transporter
```

Sem Mac: Codemagic ou GitHub Actions com `macos-latest` (veja `README.md`).

### Web (só para testes)

```bash
flutter build web --dart-define-from-file=config/web.json
python3 tool/serve_web.py --port 8095 --backend http://10.10.0.111:8765
```

## 5. Antes de cada versão nova

1. Suba `version:` no `pubspec.yaml` (ex.: `1.0.1+2`; o número depois do `+` sempre aumenta).
2. `flutter analyze` e `flutter test` sem erros.
3. Gere os builds acima.

## 6. Nunca no Git

`.env`, `*.jks`, `*.keystore`, `android/key.properties`, `google-services.json`, `GoogleService-Info.plist`
(já estão no `.gitignore`).

## 7. Notificações push (FCM) — como ativar

O código do app já está pronto e **dormente**: sem os arquivos do Firebase o app compila, abre e funciona igual, só não recebe aviso
(e a opção "Notificações" nem aparece em Minha conta). O Firebase Cloud Messaging é **gratuito**.

Contrato com o servidor (backend): `POST /api/v1/push/register {"token","platform"}`, `DELETE /api/v1/push/register {"token"}`,
`POST /api/v1/push/test → {"enabled","sent"}`. O push traz `notification{title,body}` e `data{"type","route"}`; `route` é uma tela
do app (ex.: `/bots/1`), validada no aparelho (só telas internas conhecidas; o resto é ignorado).

### Android (só precisa de uma conta Google comum)
1. Em https://console.firebase.google.com crie um projeto (plano Spark, grátis).
2. Adicione um app **Android** com o pacote `br.com.raizdev.achadinhopro` e outro com `br.com.raizdev.achadinhopro.dev` (sabor de teste).
3. Baixe o `google-services.json` (com os dois apps) e salve em `android/app/google-services.json`. Já está no `.gitignore`: **não vai para o Git**.
   Qualquer pessoa que gerar o APK precisa ter esse arquivo; sem ele o APK sai sem push.
4. Gere o APK normalmente (`flutter clean` na primeira vez). O plugin do Google só entra quando o arquivo existe.
5. Para o **servidor** enviar: Firebase → Configurações do projeto → Contas de serviço → *Gerar nova chave privada* (JSON).
   Essa chave vai só para o servidor (`.env`/arquivo fora do Git), nunca para o app.
6. Abra o app, entre, aceite "Receber avisos?" e use Minha conta → Notificações → *Enviar notificação de teste*.

### iOS (exige conta Apple Developer paga, US$ 99/ano)
Hoje o `Runner.entitlements` **não** tem `aps-environment` e o projeto não tem a capability Push, de propósito: isso quebraria a
assinatura gratuita (Personal Team) usada para testar no Mac. Quando houver a conta paga:
1. No portal da Apple, em Keys, crie uma chave **APNs** (arquivo `.p8`) e anote o Key ID e o Team ID.
2. No Firebase → Configurações do projeto → Cloud Messaging → app iOS (`br.com.raizdev.achadinhopro`): envie a chave `.p8`.
3. Baixe o `GoogleService-Info.plist` e coloque em `ios/Runner/` (no `.gitignore`); adicione o arquivo ao alvo Runner no Xcode.
4. No Xcode: Runner → Signing & Capabilities → **+ Capability → Push Notifications** (e *Background Modes → Remote notifications*).
   Isso grava `aps-environment` no `Runner.entitlements`.
5. Rode `cd ios && pod install` (ou deixe o Flutter resolver) e teste em um iPhone de verdade: o simulador não recebe push de verdade.

### Observações
- A permissão do sistema só é pedida **depois do login**, depois de uma explicação curta (nunca na abertura fria). Quem recusa pode ligar em Minha conta.
- Sair do app remove o aparelho no servidor; desligar em Minha conta também.
- Foi usado o token clássico do FCM (`getToken`). O pacote `firebase_messaging` 17 marca essa chamada como obsoleta em favor de
  `register()` (ID de instalação, outro modelo de envio direto). Enquanto o servidor usar a API HTTP v1 com `token`, o clássico é o certo.
