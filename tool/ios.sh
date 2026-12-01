#!/usr/bin/env bash
# Prepara e roda o app no iOS (só funciona em Mac com Xcode).
# Uso:  ./tool/ios.sh [sim|device|ipa|doctor]
#   sim     (padrão) abre o simulador do iPhone e roda o app
#   device  roda no iPhone conectado por cabo (precisa de assinatura no Xcode)
#   ipa     gera o .ipa de produção (precisa de conta Apple Developer paga)
#   doctor  só confere o ambiente
set -euo pipefail
cd "$(dirname "$0")/.."

modo="${1:-sim}"
CFG="config/prod.json"

[[ "$(uname)" == "Darwin" ]] || { echo "✗ iOS só compila em Mac."; exit 1; }
command -v xcodebuild >/dev/null || { echo "✗ Instale o Xcode pela App Store e abra uma vez."; exit 1; }
command -v flutter    >/dev/null || { echo "✗ Instale o Flutter 3.44+: brew install --cask flutter"; exit 1; }

# Cocoapods é obrigatório para os plugins do iOS
if ! command -v pod >/dev/null; then
  echo "→ Instalando CocoaPods..."
  brew install cocoapods
fi

# Aceita a licença e baixa os componentes do Xcode (só na primeira vez)
sudo xcodebuild -license accept 2>/dev/null || true
xcodebuild -runFirstLaunch 2>/dev/null || true

echo "→ flutter pub get"
flutter pub get

# Os modelos gerados já estão no Git; só regenera se faltarem
if ! ls lib/data/models/*.g.dart >/dev/null 2>&1; then
  echo "→ build_runner"
  dart run build_runner build --delete-conflicting-outputs
fi

echo "→ pod install"
(cd ios && pod install --repo-update)

case "$modo" in
  doctor) flutter doctor -v ;;
  sim)
    open -a Simulator
    sleep 5
    flutter run --dart-define-from-file="$CFG"
    ;;
  device)
    flutter run --release --dart-define-from-file="$CFG"
    ;;
  ipa)
    flutter build ipa --release --dart-define-from-file="$CFG"
    echo "✓ build/ios/ipa/*.ipa  (envie pelo app Transporter)"
    ;;
  *) echo "Uso: $0 [sim|device|ipa|doctor]"; exit 1 ;;
esac
