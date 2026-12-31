import 'dart:convert';
import 'dart:math';

import 'package:shared_preferences/shared_preferences.dart';

class RegisteredUser {
  const RegisteredUser({
    required this.name,
    required this.email,
    required this.mobile,
    required this.passwordSalt,
    required this.passwordHash,
    required this.createdAt,
  });

  final String name;
  final String email;
  final String mobile;
  final String passwordSalt;
  final String passwordHash;
  final String createdAt;

  Map<String, dynamic> toJson() => {
        'name': name,
        'email': email,
        'mobile': mobile,
        'passwordSalt': passwordSalt,
        'passwordHash': passwordHash,
        'createdAt': createdAt,
      };

  factory RegisteredUser.fromJson(Map<String, dynamic> json) => RegisteredUser(
        name: json['name'] as String,
        email: json['email'] as String,
        mobile: json['mobile'] as String,
        passwordSalt: json['passwordSalt'] as String,
        passwordHash: json['passwordHash'] as String,
        createdAt: json['createdAt'] as String,
      );
}

class AuthResult {
  const AuthResult({required this.success, this.message, this.user});

  final bool success;
  final String? message;
  final RegisteredUser? user;
}

class AuthService {
  static const _usersKey = 'urbania_registered_users';
  static const _currentUserKey = 'urbania_current_user_email';

  /// Generates a random salt so identical passwords never produce the same hash.
  static String _generateSalt([int length = 16]) {
    final random = Random.secure();
    final bytes = List<int>.generate(length, (_) => random.nextInt(256));
    return base64UrlEncode(bytes);
  }

  /// Derives an irreversible salted digest so plaintext passwords are never stored.
  static String _hashPassword(String password, String salt) {
    final input = utf8.encode('$salt::$password::urbania_auth_v1');
    var h1 = 0x811c9dc5;
    var h2 = 0x01000193;
    for (var round = 0; round < 64; round++) {
      for (final byte in input) {
        h1 ^= byte + round;
        h1 = (h1 * 0x01000193) & 0xffffffff;
        h2 ^= (byte ^ h1) + (round * 17);
        h2 = (h2 * 0x85ebca6b) & 0xffffffff;
      }
    }
    return '${h1.toRadixString(16).padLeft(8, '0')}${h2.toRadixString(16).padLeft(8, '0')}';
  }

  Future<List<RegisteredUser>> _loadUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_usersKey);
    if (raw == null || raw.isEmpty) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => RegisteredUser.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<AuthResult> register({
    required String name,
    required String email,
    required String mobile,
    required String password,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final users = await _loadUsers();

    if (users.any((u) => u.email == normalizedEmail)) {
      return const AuthResult(
        success: false,
        message: 'An account with this email address already exists.',
      );
    }

    final salt = _generateSalt();
    final user = RegisteredUser(
      name: name.trim(),
      email: normalizedEmail,
      mobile: mobile.trim(),
      passwordSalt: salt,
      passwordHash: _hashPassword(password, salt),
      createdAt: DateTime.now().toIso8601String(),
    );

    users.add(user);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _usersKey,
      jsonEncode(users.map((u) => u.toJson()).toList()),
    );
    await prefs.setString(_currentUserKey, normalizedEmail);

    return AuthResult(
      success: true,
      message: 'Account created successfully.',
      user: user,
    );
  }

  Future<RegisteredUser?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final currentEmail = prefs.getString(_currentUserKey);
    if (currentEmail == null) return null;
    final users = await _loadUsers();
    for (final user in users) {
      if (user.email == currentEmail) return user;
    }
    return null;
  }

  Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final users = await _loadUsers();
    final match = users.where((u) => u.email == normalizedEmail).toList();
    if (match.isEmpty) {
      return const AuthResult(
        success: false,
        message: 'No account found with this email address.',
      );
    }

    final user = match.first;
    final hashed = _hashPassword(password, user.passwordSalt);
    if (hashed != user.passwordHash) {
      return const AuthResult(
        success: false,
        message: 'Incorrect password. Please try again.',
      );
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_currentUserKey, normalizedEmail);
    return AuthResult(
      success: true,
      message: 'Signed in successfully.',
      user: user,
    );
  }

  Future<AuthResult> resetPassword({
    required String email,
    required String newPassword,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final users = await _loadUsers();
    final index = users.indexWhere((u) => u.email == normalizedEmail);
    if (index == -1) {
      return const AuthResult(
        success: false,
        message: 'No account found with this email address.',
      );
    }

    final existing = users[index];
    final newSalt = _generateSalt();
    users[index] = RegisteredUser(
      name: existing.name,
      email: existing.email,
      mobile: existing.mobile,
      passwordSalt: newSalt,
      passwordHash: _hashPassword(newPassword, newSalt),
      createdAt: existing.createdAt,
    );

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _usersKey,
      jsonEncode(users.map((u) => u.toJson()).toList()),
    );
    return const AuthResult(
      success: true,
      message: 'Password updated. You can now sign in.',
    );
  }

  Future<AuthResult> updateProfile({
    required String name,
    required String mobile,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final currentEmail = prefs.getString(_currentUserKey);
    if (currentEmail == null) {
      return const AuthResult(
        success: false,
        message: 'No signed-in user found.',
      );
    }

    final users = await _loadUsers();
    final index = users.indexWhere((u) => u.email == currentEmail);
    if (index == -1) {
      return const AuthResult(
        success: false,
        message: 'Account not found.',
      );
    }

    final existing = users[index];
    final updated = RegisteredUser(
      name: name.trim(),
      email: existing.email,
      mobile: mobile.trim(),
      passwordSalt: existing.passwordSalt,
      passwordHash: existing.passwordHash,
      createdAt: existing.createdAt,
    );
    users[index] = updated;

    await prefs.setString(
      _usersKey,
      jsonEncode(users.map((u) => u.toJson()).toList()),
    );
    return AuthResult(
      success: true,
      message: 'Profile updated successfully.',
      user: updated,
    );
  }

  Future<void> signOut() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_currentUserKey);
  }
}
