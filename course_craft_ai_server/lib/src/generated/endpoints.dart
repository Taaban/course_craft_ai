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
import 'package:serverpod/serverpod.dart' as _i1;
import '../auth/email_idp_endpoint.dart' as _i2;
import '../auth/jwt_refresh_endpoint.dart' as _i3;
import '../content/course_content_endpoint.dart' as _i4;
import '../content/exam_content_endpoint.dart' as _i5;
import '../courses/course_endpoint.dart' as _i6;
import '../exam/exam_list_endpoint.dart' as _i7;
import '../helper/helper_ai_endpoint.dart' as _i8;
import '../profile/profile_endpoint.dart' as _i9;
import '../quiz/quiz_endpoint.dart' as _i10;
import '../register/auth_endpoint.dart' as _i11;
import '../topics/topics_endpoint.dart' as _i12;
import 'package:course_craft_ai_server/src/generated/quiz/quiz.dart' as _i13;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _i14;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _i15;

class Endpoints extends _i1.EndpointDispatch {
  @override
  void initializeEndpoints(_i1.Server server) {
    var endpoints = <String, _i1.Endpoint>{
      'emailIdp': _i2.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _i3.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'content': _i4.ContentEndpoint()
        ..initialize(
          server,
          'content',
          null,
        ),
      'exam': _i5.ExamEndpoint()
        ..initialize(
          server,
          'exam',
          null,
        ),
      'course': _i6.CourseEndpoint()
        ..initialize(
          server,
          'course',
          null,
        ),
      'examList': _i7.ExamListEndpoint()
        ..initialize(
          server,
          'examList',
          null,
        ),
      'helperAi': _i8.HelperAiEndpoint()
        ..initialize(
          server,
          'helperAi',
          null,
        ),
      'profile': _i9.ProfileEndpoint()
        ..initialize(
          server,
          'profile',
          null,
        ),
      'quiz': _i10.QuizEndpoint()
        ..initialize(
          server,
          'quiz',
          null,
        ),
      'register': _i11.RegisterEndpoint()
        ..initialize(
          server,
          'register',
          null,
        ),
      'topics': _i12.TopicsEndpoint()
        ..initialize(
          server,
          'topics',
          null,
        ),
    };
    connectors['emailIdp'] = _i1.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'login': _i1.MethodConnector(
          name: 'login',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'password': _i1.ParameterDescription(
              name: 'password',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint).login(
                session,
                email: params['email'],
                password: params['password'],
              ),
        ),
        'startRegistration': _i1.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _i1.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _i1.ParameterDescription(
              name: 'accountRequestId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _i1.ParameterDescription(
              name: 'verificationCode',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _i1.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _i1.ParameterDescription(
              name: 'registrationToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'password': _i1.ParameterDescription(
              name: 'password',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _i1.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _i1.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _i1.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _i1.ParameterDescription(
              name: 'verificationCode',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _i1.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _i1.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'newPassword': _i1.ParameterDescription(
              name: 'newPassword',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
      },
    );
    connectors['jwtRefresh'] = _i1.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _i1.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _i1.ParameterDescription(
              name: 'refreshToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['jwtRefresh'] as _i3.JwtRefreshEndpoint)
                  .refreshAccessToken(
                    session,
                    refreshToken: params['refreshToken'],
                  ),
        ),
      },
    );
    connectors['content'] = _i1.EndpointConnector(
      name: 'content',
      endpoint: endpoints['content']!,
      methodConnectors: {
        'getContent': _i1.MethodConnector(
          name: 'getContent',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'topicId': _i1.ParameterDescription(
              name: 'topicId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['content'] as _i4.ContentEndpoint).getContent(
                    session,
                    userId: params['userId'],
                    topicId: params['topicId'],
                  ),
        ),
        'generateContent': _i1.MethodConnector(
          name: 'generateContent',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'topicId': _i1.ParameterDescription(
              name: 'topicId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['content'] as _i4.ContentEndpoint).generateContent(
                    session,
                    userId: params['userId'],
                    topicId: params['topicId'],
                  ),
        ),
      },
    );
    connectors['exam'] = _i1.EndpointConnector(
      name: 'exam',
      endpoint: endpoints['exam']!,
      methodConnectors: {
        'generateExam': _i1.MethodConnector(
          name: 'generateExam',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'examId': _i1.ParameterDescription(
              name: 'examId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'courseName': _i1.ParameterDescription(
              name: 'courseName',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'examDetail': _i1.ParameterDescription(
              name: 'examDetail',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'objectiveCount': _i1.ParameterDescription(
              name: 'objectiveCount',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'shortCount': _i1.ParameterDescription(
              name: 'shortCount',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'longCount': _i1.ParameterDescription(
              name: 'longCount',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['exam'] as _i5.ExamEndpoint).generateExam(
                session,
                userId: params['userId'],
                examId: params['examId'],
                courseName: params['courseName'],
                examDetail: params['examDetail'],
                objectiveCount: params['objectiveCount'],
                shortCount: params['shortCount'],
                longCount: params['longCount'],
              ),
        ),
        'getExam': _i1.MethodConnector(
          name: 'getExam',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'examId': _i1.ParameterDescription(
              name: 'examId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['exam'] as _i5.ExamEndpoint).getExam(
                session,
                userId: params['userId'],
                examId: params['examId'],
              ),
        ),
        'evaluateSubjectiveAnswer': _i1.MethodConnector(
          name: 'evaluateSubjectiveAnswer',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'question': _i1.ParameterDescription(
              name: 'question',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'studentAnswer': _i1.ParameterDescription(
              name: 'studentAnswer',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'maxMarks': _i1.ParameterDescription(
              name: 'maxMarks',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['exam'] as _i5.ExamEndpoint)
                  .evaluateSubjectiveAnswer(
                    session,
                    userId: params['userId'],
                    question: params['question'],
                    studentAnswer: params['studentAnswer'],
                    maxMarks: params['maxMarks'],
                  ),
        ),
      },
    );
    connectors['course'] = _i1.EndpointConnector(
      name: 'course',
      endpoint: endpoints['course']!,
      methodConnectors: {
        'createCourse': _i1.MethodConnector(
          name: 'createCourse',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'instructions': _i1.ParameterDescription(
              name: 'instructions',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'duration': _i1.ParameterDescription(
              name: 'duration',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'examCount': _i1.ParameterDescription(
              name: 'examCount',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['course'] as _i6.CourseEndpoint).createCourse(
                    session,
                    userId: params['userId'],
                    name: params['name'],
                    instructions: params['instructions'],
                    duration: params['duration'],
                    examCount: params['examCount'],
                  ),
        ),
        'getUserCourses': _i1.MethodConnector(
          name: 'getUserCourses',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['course'] as _i6.CourseEndpoint).getUserCourses(
                    session,
                    userId: params['userId'],
                  ),
        ),
        'getCourseById': _i1.MethodConnector(
          name: 'getCourseById',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'courseId': _i1.ParameterDescription(
              name: 'courseId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['course'] as _i6.CourseEndpoint).getCourseById(
                    session,
                    userId: params['userId'],
                    courseId: params['courseId'],
                  ),
        ),
        'updateCourseStatus': _i1.MethodConnector(
          name: 'updateCourseStatus',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'courseId': _i1.ParameterDescription(
              name: 'courseId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'status': _i1.ParameterDescription(
              name: 'status',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['course'] as _i6.CourseEndpoint)
                  .updateCourseStatus(
                    session,
                    userId: params['userId'],
                    courseId: params['courseId'],
                    status: params['status'],
                  ),
        ),
        'deleteCourse': _i1.MethodConnector(
          name: 'deleteCourse',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'courseId': _i1.ParameterDescription(
              name: 'courseId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['course'] as _i6.CourseEndpoint).deleteCourse(
                    session,
                    userId: params['userId'],
                    courseId: params['courseId'],
                  ),
        ),
      },
    );
    connectors['examList'] = _i1.EndpointConnector(
      name: 'examList',
      endpoint: endpoints['examList']!,
      methodConnectors: {
        'createExams': _i1.MethodConnector(
          name: 'createExams',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'courseId': _i1.ParameterDescription(
              name: 'courseId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'courseName': _i1.ParameterDescription(
              name: 'courseName',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'examCount': _i1.ParameterDescription(
              name: 'examCount',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'topics': _i1.ParameterDescription(
              name: 'topics',
              type: _i1.getType<List<String>>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['examList'] as _i7.ExamListEndpoint).createExams(
                    session,
                    userId: params['userId'],
                    courseId: params['courseId'],
                    courseName: params['courseName'],
                    examCount: params['examCount'],
                    topics: params['topics'],
                  ),
        ),
        'getExamById': _i1.MethodConnector(
          name: 'getExamById',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'examId': _i1.ParameterDescription(
              name: 'examId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['examList'] as _i7.ExamListEndpoint).getExamById(
                    session,
                    userId: params['userId'],
                    examId: params['examId'],
                  ),
        ),
        'getExamsByCourse': _i1.MethodConnector(
          name: 'getExamsByCourse',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'courseId': _i1.ParameterDescription(
              name: 'courseId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['examList'] as _i7.ExamListEndpoint)
                  .getExamsByCourse(
                    session,
                    userId: params['userId'],
                    courseId: params['courseId'],
                  ),
        ),
        'examPass': _i1.MethodConnector(
          name: 'examPass',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'examId': _i1.ParameterDescription(
              name: 'examId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['examList'] as _i7.ExamListEndpoint).examPass(
                    session,
                    userId: params['userId'],
                    examId: params['examId'],
                  ),
        ),
      },
    );
    connectors['helperAi'] = _i1.EndpointConnector(
      name: 'helperAi',
      endpoint: endpoints['helperAi']!,
      methodConnectors: {
        'askHelper': _i1.MethodConnector(
          name: 'askHelper',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'topicName': _i1.ParameterDescription(
              name: 'topicName',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'topicDetails': _i1.ParameterDescription(
              name: 'topicDetails',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'question': _i1.ParameterDescription(
              name: 'question',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'conversationHistory': _i1.ParameterDescription(
              name: 'conversationHistory',
              type: _i1.getType<List<String>?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['helperAi'] as _i8.HelperAiEndpoint).askHelper(
                    session,
                    userId: params['userId'],
                    topicName: params['topicName'],
                    topicDetails: params['topicDetails'],
                    question: params['question'],
                    conversationHistory: params['conversationHistory'],
                  ),
        ),
      },
    );
    connectors['profile'] = _i1.EndpointConnector(
      name: 'profile',
      endpoint: endpoints['profile']!,
      methodConnectors: {
        'createProfile': _i1.MethodConnector(
          name: 'createProfile',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'fullName': _i1.ParameterDescription(
              name: 'fullName',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'bio': _i1.ParameterDescription(
              name: 'bio',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'geminiApiKey': _i1.ParameterDescription(
              name: 'geminiApiKey',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['profile'] as _i9.ProfileEndpoint).createProfile(
                    session,
                    userId: params['userId'],
                    fullName: params['fullName'],
                    bio: params['bio'],
                    geminiApiKey: params['geminiApiKey'],
                  ),
        ),
        'getProfile': _i1.MethodConnector(
          name: 'getProfile',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['profile'] as _i9.ProfileEndpoint).getProfile(
                    session,
                    params['userId'],
                  ),
        ),
      },
    );
    connectors['quiz'] = _i1.EndpointConnector(
      name: 'quiz',
      endpoint: endpoints['quiz']!,
      methodConnectors: {
        'generateQuiz': _i1.MethodConnector(
          name: 'generateQuiz',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'topicId': _i1.ParameterDescription(
              name: 'topicId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['quiz'] as _i10.QuizEndpoint).generateQuiz(
                session,
                userId: params['userId'],
                topicId: params['topicId'],
              ),
        ),
        'submitQuiz': _i1.MethodConnector(
          name: 'submitQuiz',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'topicId': _i1.ParameterDescription(
              name: 'topicId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'selectedIndexes': _i1.ParameterDescription(
              name: 'selectedIndexes',
              type: _i1.getType<List<int>>(),
              nullable: false,
            ),
            'questions': _i1.ParameterDescription(
              name: 'questions',
              type: _i1.getType<List<_i13.QuizQuestion>>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['quiz'] as _i10.QuizEndpoint).submitQuiz(
                session,
                userId: params['userId'],
                topicId: params['topicId'],
                selectedIndexes: params['selectedIndexes'],
                questions: params['questions'],
              ),
        ),
      },
    );
    connectors['register'] = _i1.EndpointConnector(
      name: 'register',
      endpoint: endpoints['register']!,
      methodConnectors: {
        'loginOrRegister': _i1.MethodConnector(
          name: 'loginOrRegister',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'password': _i1.ParameterDescription(
              name: 'password',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['register'] as _i11.RegisterEndpoint)
                  .loginOrRegister(
                    session,
                    params['email'],
                    params['password'],
                  ),
        ),
      },
    );
    connectors['topics'] = _i1.EndpointConnector(
      name: 'topics',
      endpoint: endpoints['topics']!,
      methodConnectors: {
        'createTopics': _i1.MethodConnector(
          name: 'createTopics',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'courseId': _i1.ParameterDescription(
              name: 'courseId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'courseName': _i1.ParameterDescription(
              name: 'courseName',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'courseDuration': _i1.ParameterDescription(
              name: 'courseDuration',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'instructions': _i1.ParameterDescription(
              name: 'instructions',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['topics'] as _i12.TopicsEndpoint).createTopics(
                    session,
                    userId: params['userId'],
                    courseId: params['courseId'],
                    courseName: params['courseName'],
                    courseDuration: params['courseDuration'],
                    instructions: params['instructions'],
                  ),
        ),
        'getTopicById': _i1.MethodConnector(
          name: 'getTopicById',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'topicId': _i1.ParameterDescription(
              name: 'topicId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['topics'] as _i12.TopicsEndpoint).getTopicById(
                    session,
                    userId: params['userId'],
                    topicId: params['topicId'],
                  ),
        ),
        'getCourseTopics': _i1.MethodConnector(
          name: 'getCourseTopics',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'courseId': _i1.ParameterDescription(
              name: 'courseId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['topics'] as _i12.TopicsEndpoint).getCourseTopics(
                    session,
                    userId: params['userId'],
                    courseId: params['courseId'],
                  ),
        ),
        'updateTopicStatus': _i1.MethodConnector(
          name: 'updateTopicStatus',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'topicId': _i1.ParameterDescription(
              name: 'topicId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'status': _i1.ParameterDescription(
              name: 'status',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['topics'] as _i12.TopicsEndpoint)
                  .updateTopicStatus(
                    session,
                    userId: params['userId'],
                    topicId: params['topicId'],
                    status: params['status'],
                  ),
        ),
      },
    );
    modules['serverpod_auth_idp'] = _i14.Endpoints()
      ..initializeEndpoints(server);
    modules['serverpod_auth_core'] = _i15.Endpoints()
      ..initializeEndpoints(server);
  }
}
