import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final dioProvider = Provider<Dio>((ref) {
  final baseUrl = !kIsWeb &&
          defaultTargetPlatform == TargetPlatform.android
      ? 'http://10.0.2.2:8000/api/'
      : 'http://127.0.0.1:8000/api/';

  final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'Accept': 'application/json',
      },
    ),
  );

  ref.onDispose(() => dio.close());

  return dio;
});