import 'token_storage.dart';
import 'token_storage_mobile.dart' if (dart.library.js_interop) 'token_storage_web.dart' as impl;

/// Celular: Keychain/Keystore. Navegador: localStorage (o armazenamento seguro exige HTTPS).
TokenStorage createTokenStorage() => impl.createTokenStorage();
