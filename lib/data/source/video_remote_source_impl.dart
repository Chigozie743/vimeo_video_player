import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video_player_App/core/api/api_endpoints.dart';
import 'package:video_player_App/core/network_request/network_request.dart';
import 'package:video_player_App/core/network_retry/network_retry.dart';
import 'package:video_player_App/core/runner/response_processor.dart';
import 'package:video_player_App/data/source/video_abstract_remote_source.dart';
import 'package:video_player_App/models/videos/body/all_videos_params.dart';
import 'package:video_player_App/models/videos/response/all_videos_model.dart';
import 'package:video_player_App/services/function_file.dart';

class VideoRemoteDataSourceImpl implements VideoRemoteDataSource {
  final NetworkRequest networkRequest;
  final NetworkRetry networkRetry;

  VideoRemoteDataSourceImpl({
    required this.networkRequest,
    required this.networkRetry,
  });

  ProviderContainer container = ProviderContainer();

  @override
  Future<AllVideosModel?> getAllVideos(
      GetAllVideosParams functionParam) async {
    String url =
        '${Endpoint.getAllVideosEndpoint}?user_id=${functionParam.id}&per_page=${functionParam.perPage}&page=${functionParam.page}';
    
    try {
      final response = await networkRetry.networkRetry(
          () => networkRequest.get(
                url,
              ),
          maxAttempts: 5,
          initialDelay: const Duration(seconds: 1),
          maxDelay: const Duration(seconds: 20),
          retryIf: (e) => shouldRetry(e));

          //log(response.body);
        final data = await json.decode(response.body);

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 204) {
        try {
          return AllVideosModel.fromJson(data);
        } on Exception catch (_) {
          rethrow;
        }
      } else if (response.statusCode == 403 ||
          response.statusCode == 422 ||
          response.statusCode == 404) {
        final message = data["message"];
        throw Exception(message);
      } else {
        throw Exception("Error occurred try again later.");
        }
    } catch (e, stackTrace) {
      traceErrorMessage(
        stackTrace,
      );
      rethrow;
    }
  }

}