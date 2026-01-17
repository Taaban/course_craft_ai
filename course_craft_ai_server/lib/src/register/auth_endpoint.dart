import 'package:serverpod/serverpod.dart';
import 'dart:convert';
import 'package:crypto/crypto.dart';

import '../generated/protocol.dart';

class RegisterEndpoint extends Endpoint {

  String _hash(String password) {
    return sha256.convert(utf8.encode(password)).toString();
  }

  /// Login or Register
  Future<int> loginOrRegister(
      Session session,
      String email,
      String password,
      ) async {

    // Check if user exists
    var user = await User.db.findFirstRow(
      session,
      where: (u) => u.email.equals(email),
    );

    if (user != null) {
      // User exists → check password
      if (user.passwordHash != _hash(password)) {
        throw Exception('Incorrect password');
      }
      return user.id!;
    }

    // User does not exist → create
    user = User(
      email: email,
      passwordHash: _hash(password),
      createdAt: DateTime.now(),
    );

    final inserted = await User.db.insertRow(session, user);
    return inserted.id!;
  }
}
