import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:osolutions_riverpod/core/api/failure.dart';

import '../login_model.dart';

class LoginRepo {
  Future<LoginModel> login({
    required String email,
    required String password,
  }) async {
    try {
      await Future.delayed(const Duration(seconds: 2));
      return LoginModel.fromJson({
        'email': email,
        'id': 1,
        'name': 'John Doe',
      });
    } catch (e) {
      if (e is DioException) {
        throw ApiException(failure: ServerFailure.fromServerError(e));
      }
      throw ApiException(failure: ServerFailure(message: e.toString()));
    }
  }


  Future<LoginModel> register({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      await Future.delayed(const Duration(seconds: 2));
      return LoginModel.fromJson({
        'email': email,
        'id': 1,
        'name': name,
      });
    } catch (e) {
      if (e is DioException) {
        throw ApiException(failure: ServerFailure.fromServerError(e));
      }
      throw ApiException(failure: ServerFailure(message: e.toString()));
    }
  }
}



final loginRepositoryProvider = Provider<LoginRepo>((ref) => LoginRepo());
