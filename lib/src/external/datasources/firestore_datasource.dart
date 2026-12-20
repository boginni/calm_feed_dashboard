import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:feature_auth/feature_auth.dart';

import '../../domain/dashboard_failures.dart';
import '../dto/models/firestore_document_model.dart';

/// Firestore's REST API as the signed-in user, so the project's rules decide what they may read and change.
class FirestoreDatasource {
  const FirestoreDatasource(
    this.dio,
    this.session, {
    required this.projectId,
    this.emulatorHost = '',
  });

  final Dio dio;

  final AuthSessionRepository session;

  final String projectId;

  final String emulatorHost;

  String get documentsUrl {
    final host = emulatorHost.isEmpty
        ? 'https://firestore.googleapis.com'
        : 'http://$emulatorHost';

    return '$host/v1/projects/$projectId/databases/(default)/documents';
  }

  /// The signed-in user's id.
  Future<String> currentUserId() async {
    final userResult = await session.currentUser();
    final user = userResult.isSuccess ? userResult.success : null;

    if (user == null) {
      throw const SignedOutFailure();
    }

    return user.id;
  }

  /// The claims in the signed-in user's ID token, such as `admin`. `isFresh` gets a new token first, so a
  /// claim given since signing in (relay-server/bin/set-admin) shows without signing out.
  Future<Map<String, dynamic>> tokenClaims({bool isFresh = false}) async {
    if (isFresh) {
      final reloadResult = await session.reloadUser();

      if (reloadResult.isFailure) {
        throw reloadResult.failure;
      }
    }

    final token = await _idToken();
    final parts = token.split('.');

    if (parts.length != 3) {
      return const {};
    }

    final payload = base64Url.normalize(parts[1]);

    return jsonDecode(utf8.decode(base64Url.decode(payload)))
        as Map<String, dynamic>;
  }

  /// Null when the document doesn't exist or the rules don't let this user read it: for optional settings, so a
  /// page still opens before newer rules are deployed.
  Future<FirestoreDocumentModel?> getDocumentOrNull(String path) async {
    try {
      return await getDocument(path);
    } on DioException catch (error) {
      if (error.response?.statusCode == 403) {
        return null;
      }

      rethrow;
    }
  }

  /// Null when the document doesn't exist.
  Future<FirestoreDocumentModel?> getDocument(String path) async {
    try {
      final response = await dio.get<Map<String, dynamic>>(
        '$documentsUrl/$path',
        options: await _authorizedOptions(),
      );

      return FirestoreDocumentModel.fromJson(response.data ?? const {});
    } on DioException catch (error) {
      if (error.response?.statusCode == 404) {
        return null;
      }

      rethrow;
    }
  }

  /// The documents of `collectionId` under `parentPath` ('' for the top level), sorted by `orderBy`.
  Future<List<FirestoreDocumentModel>> queryDocuments(
    String collectionId, {
    String parentPath = '',
    String orderBy = '',
    bool isDescending = false,
    int limit = 0,
    String equalField = '',
    String equalValue = '',
  }) async {
    final response = await dio.post<List<dynamic>>(
      parentPath.isEmpty
          ? '$documentsUrl:runQuery'
          : '$documentsUrl/$parentPath:runQuery',
      data: {
        'structuredQuery': {
          'from': [
            {'collectionId': collectionId},
          ],
          if (equalField.isNotEmpty)
            'where': {
              'fieldFilter': {
                'field': {'fieldPath': equalField},
                'op': 'EQUAL',
                'value': {'stringValue': equalValue},
              },
            },
          if (orderBy.isNotEmpty)
            'orderBy': [
              {
                'field': {'fieldPath': orderBy},
                'direction': isDescending ? 'DESCENDING' : 'ASCENDING',
              },
            ],
          if (limit > 0) 'limit': limit,
        },
      },
      options: await _authorizedOptions(),
    );

    final rows = (response.data ?? const []).cast<Map<String, dynamic>>();
    final foundDocuments = rows
        .map((row) => row['document'])
        .whereType<Map<String, dynamic>>();

    return [
      for (final document in foundDocuments)
        FirestoreDocumentModel.fromJson(document),
    ];
  }

  /// Changes only `fields` of a document; unless `needsExistingDocument`, creates it when it doesn't exist.
  Future<void> updateFields(
    String path,
    Map<String, Object?> fields, {
    bool needsExistingDocument = true,
  }) async {
    await dio.patch<void>(
      '$documentsUrl/$path',
      queryParameters: {
        'updateMask.fieldPaths': fields.keys.toList(),
        if (needsExistingDocument) 'currentDocument.exists': true,
      },
      data: {
        'fields': {
          for (final changedField in fields.entries)
            changedField.key: FirestoreDocumentModel.encodeValue(
              changedField.value,
            ),
        },
      },
      options: (await _authorizedOptions()).copyWith(
        listFormat: ListFormat.multi,
      ),
    );
  }

  Future<void> deleteDocument(String path) async {
    await dio.delete<void>(
      '$documentsUrl/$path',
      options: await _authorizedOptions(),
    );
  }

  Future<Options> _authorizedOptions() async {
    return Options(
      headers: {'Authorization': 'Bearer ${await _idToken()}'},
      listFormat: ListFormat.multiCompatible,
    );
  }

  Future<String> _idToken() async {
    final tokenResult = await session.accessToken();

    if (tokenResult.isFailure) {
      throw tokenResult.failure;
    }

    final token = tokenResult.success;

    if (token == null || token.isEmpty) {
      throw const SignedOutFailure();
    }

    return token;
  }
}
