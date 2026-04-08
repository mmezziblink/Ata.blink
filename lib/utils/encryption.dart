import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' as crypt;
import 'package:encrypt/encrypt.dart' as encrypt;

class Encryption {
  static String textToHash = 'BRG@CLT@-**YYYY';
  static List<int> bytes = utf8.encode(textToHash);
  static crypt.Digest sha512Result = crypt.sha512.convert(bytes);

  static String hashedText = sha512Result.toString();

  static final keyBytes = crypt.sha512
      .convert(utf8.encode(hashedText.substring(0, 16)))
      .bytes;
  static final key = encrypt.Key(Uint8List.fromList(keyBytes.sublist(0, 16)));
  static final iv = encrypt.IV(Uint8List.fromList(keyBytes.sublist(16, 32)));

  static String encryptText(String? plainText) {
    try {
      final encrypted = encrypt.Encrypter(
        encrypt.AES(key, mode: encrypt.AESMode.cbc),
      );
      final myEncrypted = encrypted.encrypt(plainText!, iv: iv);
      return myEncrypted.base64;
    } catch (e) {
      return "";
    }
  }

  static String decryptText(String ciphertext) {
    try {
      final decrypted = encrypt.Encrypter(
        encrypt.AES(key, mode: encrypt.AESMode.cbc),
      );
      final dec = decrypted.decrypt64(ciphertext, iv: iv);
      return dec;
    } catch (e) {
      print("my exception is $e");
      return "";
    }
  }
}
