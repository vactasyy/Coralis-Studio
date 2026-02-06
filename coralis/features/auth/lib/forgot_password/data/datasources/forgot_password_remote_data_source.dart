import 'package:core/core.dart';

import '../models/body/forgot_password_body.dart';
import '../models/response/forgot_password_response.dart';

abstract class ForgotPasswordRemoteDataSource {
  Future<ForgotPasswordResponse> forgotPassword(
    ForgotPasswordBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  });
}

class ForgotPasswordRemoteDataSourceImpl
    implements ForgotPasswordRemoteDataSource {
  ForgotPasswordRemoteDataSourceImpl({required this.http});

  final MorphemeHttp http;

  @override
  Future<ForgotPasswordResponse> forgotPassword(
    ForgotPasswordBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  }) async {
    // GANTI http.get menjadi http.post agar sinkron dengan Node.js
    final response = await http.post(
      MorphemeEndpoints.forgotPassword,
      body: body.toMap(),
      headers: headers,
      // Gunakan AsyncOrCacheStrategy atau null agar tidak nyangkut di cache lama
      cacheStrategy: cacheStrategy, 
    );
    return ForgotPasswordResponse.fromJson(response.body);
  }
}
