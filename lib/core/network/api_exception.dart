import 'package:dio/dio.dart';

/// API 异常封装
class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final dynamic data;

  const ApiException({
    required this.message,
    this.statusCode,
    this.data,
  });

  factory ApiException.fromDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return const ApiException(message: '连接超时，请检查网络');
      case DioExceptionType.sendTimeout:
        return const ApiException(message: '发送超时，请稍后重试');
      case DioExceptionType.receiveTimeout:
        return const ApiException(message: '接收超时，请稍后重试');
      case DioExceptionType.badResponse:
        return ApiException(
          message: _parseResponseMessage(error.response),
          statusCode: error.response?.statusCode,
          data: error.response?.data,
        );
      case DioExceptionType.cancel:
        return const ApiException(message: '请求已取消');
      case DioExceptionType.connectionError:
        return const ApiException(message: '网络连接异常，请检查网络');
      default:
        return const ApiException(message: '网络异常，请稍后重试');
    }
  }

  static String _parseResponseMessage(Response? response) {
    final int? statusCode = response?.statusCode;
    switch (statusCode) {
      case 400:
        return '请求参数错误';
      case 401:
        return '未授权，请重新登录';
      case 403:
        return '拒绝访问';
      case 404:
        return '请求资源不存在';
      case 500:
        return '服务器内部错误';
      case 502:
        return '网关错误';
      case 503:
        return '服务不可用';
      default:
        return '请求失败（$statusCode）';
    }
  }

  @override
  String toString() => 'ApiException: $message (statusCode: $statusCode)';
}
