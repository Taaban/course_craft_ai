import 'package:serverpod/server.dart';

import '../generated/profile/profile.dart';

class ProfileEndpoint extends Endpoint {
  Future<Profile> createProfile(
    Session session, {
    required int userId,
    required String fullName,
    required String bio,
    required String geminiApiKey,
  }) async {
    var profile = await Profile.db.findFirstRow(
      session,
      where: (p) => p.userId.equals(userId),
    );

    if (profile != null) {
      profile.fullName = fullName;
      profile.bio = bio;
      profile.geminiApiKey = geminiApiKey;
      await Profile.db.updateRow(session, profile);
      return profile;
    } else {
      final newProfile = Profile(
        userId: userId,
        fullName: fullName,
        bio: bio,
        createdAt: DateTime.now(),
        geminiApiKey: geminiApiKey,
      );
      await Profile.db.insertRow(session, newProfile);
      return newProfile;
    }
  }

  Future<Profile?> getProfile(Session session, int userId) async {
    return await Profile.db.findFirstRow(
      session,
      where: (p) => p.userId.equals(userId),
    );
  }
}
