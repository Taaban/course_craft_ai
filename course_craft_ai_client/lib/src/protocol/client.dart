/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _i1;
import 'package:serverpod_client/serverpod_client.dart' as _i2;
import 'dart:async' as _i3;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i4;
import 'package:course_craft_ai_client/src/protocol/content/course_content.dart'
    as _i5;
import 'package:course_craft_ai_client/src/protocol/content/exam_content.dart'
    as _i6;
import 'package:course_craft_ai_client/src/protocol/courses/courses.dart'
    as _i7;
import 'package:course_craft_ai_client/src/protocol/exam/exam.dart' as _i8;
import 'package:course_craft_ai_client/src/protocol/profile/profile.dart'
    as _i9;
import 'package:course_craft_ai_client/src/protocol/quiz/quiz.dart' as _i10;
import 'package:course_craft_ai_client/src/protocol/topics/topics.dart' as _i11;
import 'protocol.dart' as _i12;

/// By extending [EmailIdpBaseEndpoint], the email identity provider endpoints
/// are made available on the server and enable the corresponding sign-in widget
/// on the client.
/// {@category Endpoint}
class EndpointEmailIdp extends _i1.EndpointEmailIdpBase {
  EndpointEmailIdp(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _i3.Future<_i4.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_i4.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Always returns a account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  @override
  _i3.Future<_i2.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_i2.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _i3.Future<String> verifyRegistrationCode({
    required _i2.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _i3.Future<_i4.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_i4.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _i3.Future<_i2.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_i2.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _i3.Future<String> verifyPasswordResetCode({
    required _i2.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _i3.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _i4.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _i3.Future<_i4.AuthSuccess> refreshAccessToken({
    required String refreshToken,
  }) => caller.callServerEndpoint<_i4.AuthSuccess>(
    'jwtRefresh',
    'refreshAccessToken',
    {'refreshToken': refreshToken},
    authenticated: false,
  );
}

/// {@category Endpoint}
class EndpointContent extends _i2.EndpointRef {
  EndpointContent(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'content';

  _i3.Future<_i5.Content?> getContent({
    required int userId,
    required int topicId,
  }) => caller.callServerEndpoint<_i5.Content?>(
    'content',
    'getContent',
    {
      'userId': userId,
      'topicId': topicId,
    },
  );

  _i3.Future<_i5.Content> generateContent({
    required int userId,
    required int topicId,
  }) => caller.callServerEndpoint<_i5.Content>(
    'content',
    'generateContent',
    {
      'userId': userId,
      'topicId': topicId,
    },
  );
}

/// {@category Endpoint}
class EndpointExam extends _i2.EndpointRef {
  EndpointExam(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'exam';

  _i3.Future<List<_i6.ExamContent>> generateExam({
    required int userId,
    required int examId,
    required String courseName,
    required String examDetail,
    required int objectiveCount,
    required int shortCount,
    required int longCount,
  }) => caller.callServerEndpoint<List<_i6.ExamContent>>(
    'exam',
    'generateExam',
    {
      'userId': userId,
      'examId': examId,
      'courseName': courseName,
      'examDetail': examDetail,
      'objectiveCount': objectiveCount,
      'shortCount': shortCount,
      'longCount': longCount,
    },
  );

  _i3.Future<List<_i6.ExamContent>> getExam({
    required int userId,
    required int examId,
  }) => caller.callServerEndpoint<List<_i6.ExamContent>>(
    'exam',
    'getExam',
    {
      'userId': userId,
      'examId': examId,
    },
  );

  _i3.Future<int> evaluateSubjectiveAnswer({
    required int userId,
    required String question,
    required String studentAnswer,
    required int maxMarks,
  }) => caller.callServerEndpoint<int>(
    'exam',
    'evaluateSubjectiveAnswer',
    {
      'userId': userId,
      'question': question,
      'studentAnswer': studentAnswer,
      'maxMarks': maxMarks,
    },
  );
}

/// {@category Endpoint}
class EndpointCourse extends _i2.EndpointRef {
  EndpointCourse(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'course';

  _i3.Future<_i7.Course> createCourse({
    required int userId,
    required String name,
    required String instructions,
    required int duration,
    int? examCount,
  }) => caller.callServerEndpoint<_i7.Course>(
    'course',
    'createCourse',
    {
      'userId': userId,
      'name': name,
      'instructions': instructions,
      'duration': duration,
      'examCount': examCount,
    },
  );

  _i3.Future<List<_i7.Course>> getUserCourses({required int userId}) =>
      caller.callServerEndpoint<List<_i7.Course>>(
        'course',
        'getUserCourses',
        {'userId': userId},
      );

  _i3.Future<_i7.Course?> getCourseById({
    required int userId,
    required int courseId,
  }) => caller.callServerEndpoint<_i7.Course?>(
    'course',
    'getCourseById',
    {
      'userId': userId,
      'courseId': courseId,
    },
  );

  _i3.Future<void> updateCourseStatus({
    required int userId,
    required int courseId,
    required String status,
  }) => caller.callServerEndpoint<void>(
    'course',
    'updateCourseStatus',
    {
      'userId': userId,
      'courseId': courseId,
      'status': status,
    },
  );

  _i3.Future<bool> deleteCourse({
    required int userId,
    required int courseId,
  }) => caller.callServerEndpoint<bool>(
    'course',
    'deleteCourse',
    {
      'userId': userId,
      'courseId': courseId,
    },
  );
}

/// {@category Endpoint}
class EndpointExamList extends _i2.EndpointRef {
  EndpointExamList(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'examList';

  _i3.Future<List<_i8.Exam>> createExams({
    required int userId,
    required int courseId,
    required String courseName,
    required int examCount,
    required List<String> topics,
  }) => caller.callServerEndpoint<List<_i8.Exam>>(
    'examList',
    'createExams',
    {
      'userId': userId,
      'courseId': courseId,
      'courseName': courseName,
      'examCount': examCount,
      'topics': topics,
    },
  );

  _i3.Future<_i8.Exam?> getExamById({
    required int userId,
    required int examId,
  }) => caller.callServerEndpoint<_i8.Exam?>(
    'examList',
    'getExamById',
    {
      'userId': userId,
      'examId': examId,
    },
  );

  _i3.Future<List<_i8.Exam>> getExamsByCourse({
    required int userId,
    required int courseId,
  }) => caller.callServerEndpoint<List<_i8.Exam>>(
    'examList',
    'getExamsByCourse',
    {
      'userId': userId,
      'courseId': courseId,
    },
  );

  _i3.Future<bool> examPass({
    required int userId,
    required int examId,
  }) => caller.callServerEndpoint<bool>(
    'examList',
    'examPass',
    {
      'userId': userId,
      'examId': examId,
    },
  );
}

/// {@category Endpoint}
class EndpointHelperAi extends _i2.EndpointRef {
  EndpointHelperAi(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'helperAi';

  _i3.Future<String> askHelper({
    required int userId,
    required String topicName,
    required String topicDetails,
    required String question,
    List<String>? conversationHistory,
  }) => caller.callServerEndpoint<String>(
    'helperAi',
    'askHelper',
    {
      'userId': userId,
      'topicName': topicName,
      'topicDetails': topicDetails,
      'question': question,
      'conversationHistory': conversationHistory,
    },
  );
}

/// {@category Endpoint}
class EndpointProfile extends _i2.EndpointRef {
  EndpointProfile(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'profile';

  _i3.Future<_i9.Profile> createProfile({
    required int userId,
    required String fullName,
    required String bio,
    required String geminiApiKey,
  }) => caller.callServerEndpoint<_i9.Profile>(
    'profile',
    'createProfile',
    {
      'userId': userId,
      'fullName': fullName,
      'bio': bio,
      'geminiApiKey': geminiApiKey,
    },
  );

  _i3.Future<_i9.Profile?> getProfile(int userId) =>
      caller.callServerEndpoint<_i9.Profile?>(
        'profile',
        'getProfile',
        {'userId': userId},
      );
}

/// {@category Endpoint}
class EndpointQuiz extends _i2.EndpointRef {
  EndpointQuiz(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'quiz';

  _i3.Future<List<_i10.QuizQuestion>> generateQuiz({
    required int userId,
    required int topicId,
  }) => caller.callServerEndpoint<List<_i10.QuizQuestion>>(
    'quiz',
    'generateQuiz',
    {
      'userId': userId,
      'topicId': topicId,
    },
  );

  _i3.Future<bool> submitQuiz({
    required int userId,
    required int topicId,
    required List<int> selectedIndexes,
    required List<_i10.QuizQuestion> questions,
  }) => caller.callServerEndpoint<bool>(
    'quiz',
    'submitQuiz',
    {
      'userId': userId,
      'topicId': topicId,
      'selectedIndexes': selectedIndexes,
      'questions': questions,
    },
  );
}

/// {@category Endpoint}
class EndpointRegister extends _i2.EndpointRef {
  EndpointRegister(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'register';

  /// Login or Register
  _i3.Future<int> loginOrRegister(
    String email,
    String password,
  ) => caller.callServerEndpoint<int>(
    'register',
    'loginOrRegister',
    {
      'email': email,
      'password': password,
    },
  );
}

/// {@category Endpoint}
class EndpointTopics extends _i2.EndpointRef {
  EndpointTopics(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'topics';

  _i3.Future<List<_i11.Topic>> createTopics({
    required int userId,
    required int courseId,
    required String courseName,
    required int courseDuration,
    required String instructions,
  }) => caller.callServerEndpoint<List<_i11.Topic>>(
    'topics',
    'createTopics',
    {
      'userId': userId,
      'courseId': courseId,
      'courseName': courseName,
      'courseDuration': courseDuration,
      'instructions': instructions,
    },
  );

  _i3.Future<_i11.Topic?> getTopicById({
    required int userId,
    required int topicId,
  }) => caller.callServerEndpoint<_i11.Topic?>(
    'topics',
    'getTopicById',
    {
      'userId': userId,
      'topicId': topicId,
    },
  );

  _i3.Future<List<_i11.Topic>> getCourseTopics({
    required int userId,
    required int courseId,
  }) => caller.callServerEndpoint<List<_i11.Topic>>(
    'topics',
    'getCourseTopics',
    {
      'userId': userId,
      'courseId': courseId,
    },
  );

  _i3.Future<void> updateTopicStatus({
    required int userId,
    required int topicId,
    required String status,
  }) => caller.callServerEndpoint<void>(
    'topics',
    'updateTopicStatus',
    {
      'userId': userId,
      'topicId': topicId,
      'status': status,
    },
  );
}

class Modules {
  Modules(Client client) {
    serverpod_auth_idp = _i1.Caller(client);
    serverpod_auth_core = _i4.Caller(client);
  }

  late final _i1.Caller serverpod_auth_idp;

  late final _i4.Caller serverpod_auth_core;
}

class Client extends _i2.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    @Deprecated(
      'Use authKeyProvider instead. This will be removed in future releases.',
    )
    super.authenticationKeyManager,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _i2.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_i2.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
  }) : super(
         host,
         _i12.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
       ) {
    emailIdp = EndpointEmailIdp(this);
    jwtRefresh = EndpointJwtRefresh(this);
    content = EndpointContent(this);
    exam = EndpointExam(this);
    course = EndpointCourse(this);
    examList = EndpointExamList(this);
    helperAi = EndpointHelperAi(this);
    profile = EndpointProfile(this);
    quiz = EndpointQuiz(this);
    register = EndpointRegister(this);
    topics = EndpointTopics(this);
    modules = Modules(this);
  }

  late final EndpointEmailIdp emailIdp;

  late final EndpointJwtRefresh jwtRefresh;

  late final EndpointContent content;

  late final EndpointExam exam;

  late final EndpointCourse course;

  late final EndpointExamList examList;

  late final EndpointHelperAi helperAi;

  late final EndpointProfile profile;

  late final EndpointQuiz quiz;

  late final EndpointRegister register;

  late final EndpointTopics topics;

  late final Modules modules;

  @override
  Map<String, _i2.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'content': content,
    'exam': exam,
    'course': course,
    'examList': examList,
    'helperAi': helperAi,
    'profile': profile,
    'quiz': quiz,
    'register': register,
    'topics': topics,
  };

  @override
  Map<String, _i2.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
