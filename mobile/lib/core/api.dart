import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'config.dart';

class ApiException implements Exception {
  ApiException(this.message, [this.status]);
  final String message;
  final int? status;
  @override
  String toString() => message;
}

/// Client HTTP : ajoute le jeton, le rafraîchit automatiquement une fois en cas de 401.
class Api {
  Api()
      : _dio = Dio(BaseOptions(
          baseUrl: AppConfig.apiBase,
          connectTimeout: const Duration(seconds: 90),
          receiveTimeout: const Duration(seconds: 90),
        ));

  final Dio _dio;
  final _store = const FlutterSecureStorage();
  String? _access;
  String? _refresh;

  bool get hasSession => _access != null;

  Future<void> load() async {
    _access = await _store.read(key: 'access');
    _refresh = await _store.read(key: 'refresh');
  }

  Future<void> _save(String access, String? refresh) async {
    _access = access;
    _refresh = refresh;
    await _store.write(key: 'access', value: access);
    if (refresh != null) await _store.write(key: 'refresh', value: refresh);
  }

  Future<void> clear() async {
    _access = null;
    _refresh = null;
    await _store.deleteAll();
  }

  Future<dynamic> _send(String method, String path,
      {Object? data, Map<String, dynamic>? query, bool retry = true}) async {
    try {
      final res = await _dio.request(
        path,
        data: data,
        queryParameters: query,
        options: Options(
          method: method,
          headers: _access == null ? null : {'Authorization': 'Bearer $_access'},
        ),
      );
      return res.data;
    } on DioException catch (e) {
      final code = e.response?.statusCode;
      if (code == 401 && retry && _refresh != null && await _tryRefresh()) {
        return _send(method, path, data: data, query: query, retry: false);
      }
      final detail = e.response?.data;
      String msg = 'Connexion impossible. Vérifiez votre réseau.';
      if (detail is Map && detail['detail'] is String) {
        msg = detail['detail'] as String;
      } else if (detail is Map && detail['detail'] is List) {
        msg = 'Données invalides.';
      }
      throw ApiException(msg, code);
    }
  }

  Future<bool> _tryRefresh() async {
    try {
      final res = await _dio.post('/auth/refresh', data: {'refresh_token': _refresh});
      await _save(res.data['access_token'] as String, res.data['refresh_token'] as String?);
      return true;
    } catch (_) {
      await clear();
      return false;
    }
  }

  Future<dynamic> get(String path, {Map<String, dynamic>? query}) => _send('GET', path, query: query);
  Future<dynamic> post(String path, {Object? data}) => _send('POST', path, data: data);
  Future<dynamic> put(String path, {Object? data}) => _send('PUT', path, data: data);
  Future<dynamic> delete(String path) => _send('DELETE', path);

  Future<void> login(String email, String password) async {
    final res = await _send('POST', '/auth/login', data: {'email': email, 'password': password}, retry: false);
    await _save(res['access_token'] as String, res['refresh_token'] as String?);
  }

  Future<void> register(String name, String email, String password) =>
      _send('POST', '/auth/register',
          data: {'display_name': name, 'email': email, 'password': password}, retry: false);
}
