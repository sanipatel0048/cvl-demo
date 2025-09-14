

/*
class JwtHelper {
  static final _key = Key.fromUtf8('myLSloankeysupersecretnooneknows');
  static final _iv = IV.fromLength(16);

  static String generateToken(Map<String, dynamic> payload) {
    final encrypter = Encrypter(AES(_key));
    final jsonPayload = jsonEncode(payload);
    final encrypted = encrypter.encrypt(jsonPayload, iv: _iv);
    return encrypted.base64;
  }

  static Map<String, dynamic>? decryptToken(String token) {
    try {
      final encrypter = Encrypter(AES(_key));
      final decrypted = encrypter.decrypt64(token, iv: _iv);
      return jsonDecode(decrypted);
    } catch (e) {
      debugPrint('Decryption error: $e');
      return null;
    }
  }
}
*/
