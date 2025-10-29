import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:osolutions_riverpod/core/api/endpoint.dart';

class ApiHelper {
  late final Dio _dio;

  ApiHelper(){
    final timeoutDuration = Duration(seconds: 30);
    _dio = Dio();
    _dio
      ..options.baseUrl = EndPoint.baseUrl
      ..options.receiveTimeout = timeoutDuration
      ..options.receiveDataWhenStatusError = true
      ..options.sendTimeout = timeoutDuration
      ..options.connectTimeout = timeoutDuration;
    addHeader();
  }


   void addHeader() {
    _dio.options.headers = {
      'Authorization': 'Bearer ${EndPoint.anonKey}',
      'apikey': EndPoint.anonKey,
      'Content-Type': 'application/json',
      'Prefer': 'return=representation',
    };
  }

  Future<Response> getData({
    required String url,
    dynamic queryParameters,
  }) async {
    return await _dio.get(url, queryParameters: queryParameters);
  }

  Future<Response> postData({required String url, dynamic data}) async {
    return await _dio.post(url, data: data);
  }


  Future<Response> putData({required String url, dynamic data}) async {
    return await _dio.put(url, data: data);
  }

  Future<Response> deleteData({required String url}) async {
    return await _dio.delete(url);
  }

  Future<Response> patchData({required String url, dynamic data}) async {
    return await _dio.patch(url, data: data);
  }


}


final apiHelperProvider = Provider<ApiHelper>((ref) => ApiHelper());
