import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';

/// Salted iterated SHA-256 PIN hashing utilities for offline owner protection (RNF-005).
class PinHasher {
  const PinHasher._();

  static final RegExp _pinRegex = RegExp(r'^\d{4,8}$');

  /// Validates that [pin] contains 4 to 8 numeric digits.
  static void validatePinFormat(String pin) {
    final trimmed = pin.trim();
    if (!_pinRegex.hasMatch(trimmed)) {
      throw ArgumentError.value(
        pin,
        'pin',
        'El PIN debe tener entre 4 y 8 dígitos numéricos.',
      );
    }
  }

  /// Generates a cryptographically secure 16-byte hex salt.
  static String generateSalt() {
    final random = Random.secure();
    final bytes = List<int>.generate(16, (_) => random.nextInt(256));
    return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }

  /// Computes an iterated salted SHA-256 digest of [pin].
  static String hashPin({
    required String pin,
    required String salt,
    int iterations = 10000,
  }) {
    final cleanPin = pin.trim();
    List<int> bytes = utf8.encode('$salt:$cleanPin');
    for (var i = 0; i < iterations; i++) {
      bytes = sha256.convert(bytes).bytes;
    }
    return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }

  /// Verifies [pin] against [expectedHash] using constant-time byte comparison.
  static bool verifyPin({
    required String pin,
    required String salt,
    required String expectedHash,
    int iterations = 10000,
  }) {
    final candidate = hashPin(pin: pin, salt: salt, iterations: iterations);
    if (candidate.length != expectedHash.length) return false;
    var diff = 0;
    for (var i = 0; i < candidate.length; i++) {
      diff |= candidate.codeUnitAt(i) ^ expectedHash.codeUnitAt(i);
    }
    return diff == 0;
  }
}
