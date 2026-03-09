import 'package:dio/dio.dart';

import '../utils/logger_util.dart';

/// API 请求拦截器：处理 Token、日志等
class ApiInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    LoggerUtil.info(
      '请求: ${options.method} ${options.uri}',
    );
    // TODO: 从本地存储读取 Token 并注入 Header
    // options.headers['Authorization'] = 'Bearer $token';
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    LoggerUtil.info(
      '响应: ${response.statusCode} ${response.requestOptions.uri}',
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    LoggerUtil.error(
      '请求错误: ${err.requestOptions.uri}',
      err,
    );
    handler.next(err);
  }
}
