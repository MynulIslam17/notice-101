import 'package:dio/dio.dart';

import '../../../../core/errors/app_failure.dart';
import '../../../../core/network/dio_failure_mapper.dart';
import '../../domain/entities/notice.dart';
import '../../domain/repositories/notice_repository.dart';
import '../models/notice_dto.dart';

/// [NoticeRepository] backed by the notices API through Dio.
///
/// Every error is converted to an [AppFailure], so callers never see raw
/// exceptions.
class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl(this._dio);

  final Dio _dio;

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) {
    return _guard(() async {
      final response = await _dio.get<Map<String, dynamic>>(
        '/notices',
        queryParameters: unreadOnly ? {'filter': 'unread'} : null,
      );
      final notices = response.data!['notices'] as List<dynamic>;
      return [
        for (final json in notices)
          NoticeDto.fromJson(json as Map<String, dynamic>).toEntity(),
      ];
    });
  }

  @override
  Future<void> markAsRead(String id) {
    return _guard(() async {
      final response = await _dio.post<Map<String, dynamic>>(
        '/notices/${Uri.encodeComponent(id)}/read',
      );
      if (response.data?['is_read'] != true) {
        throw UnexpectedFailure(response.data);
      }
    });
  }

  @override
  Future<void> markAsUnread(String id) {
    return _guard(() async {
      final response = await _dio.post<Map<String, dynamic>>(
        '/notices/${Uri.encodeComponent(id)}/unread',
      );
      if (response.data?['is_read'] != false) {
        throw UnexpectedFailure(response.data);
      }
    });
  }

  @override
  Future<int> markAllAsRead() {
    return _guard(() async {
      final response = await _dio.post<Map<String, dynamic>>(
        '/notices/read-all',
      );
      return (response.data!['updated'] as num).toInt();
    });
  }

  Future<T> _guard<T>(Future<T> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      throw mapDioException(error);
    } on AppFailure {
      rethrow;
    } catch (error) {
      throw UnexpectedFailure(error);
    }
  }
}
