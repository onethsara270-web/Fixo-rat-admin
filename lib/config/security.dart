import 'dart:convert';
import 'package:crypto/crypto.dart';

class Security {
  static const _p1 = 'fixo';
  static const _p2 = 'dev';
  static const _p3 = '123';
  static const _salt = 'F1x0\$#2026';

  static String _hash(String s) =>
      sha256.convert(utf8.encode('$_salt$s$_salt')).toString();

  static bool validateKey(String input) {
    if (input.isEmpty || input.length > 64) return false;
    final expected = _hash('$_p1$_p2$_p3');
    final got = _hash(input.trim());
    if (expected.length != got.length) return false;
    var diff = 0;
    for (var i = 0; i < expected.length; i++) {
      diff |= expected.codeUnitAt(i) ^ got.codeUnitAt(i);
    }
    return diff == 0;
  }
}