import 'package:dartz/dartz.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video_player_App/core/failures/failures.dart';
import 'package:video_player_App/core/network_info/network_info.dart';
import 'package:video_player_App/core/runner/service.dart';
import 'package:video_player_App/data/repositories/video_repository.dart';
import 'package:video_player_App/data/source/video_abstract_remote_source.dart';
import 'package:video_player_App/models/videos/body/all_videos_params.dart';
import 'package:video_player_App/models/videos/response/all_videos_model.dart';
import 'package:video_player_App/provider/core/core_providers.dart';
import 'package:video_player_App/provider/source/source_provider_remote.dart';

class VideoRepositoryImpl implements VideoRepository {
  final NetworkInfo _networkInfo;
  final VideoRemoteDataSource _apiDataSource;

  VideoRepositoryImpl({required Ref ref})
      : _apiDataSource = ref.read(videoRemoteSourceProvider),
        _networkInfo = ref.read(networkInfoProvider);

  
  @override
  Future<Either<Failure, AllVideosModel?>>
      getAllVideos(
          GetAllVideosParams functionParam) {
    ServiceRunner<Failure, AllVideosModel?> sR =
        ServiceRunner(_networkInfo);
    Future<Either<Failure, AllVideosModel?>> responseIs =
        sR.tryRemoteandCatch(
      call: _apiDataSource.getAllVideos(functionParam),
      errorTitle: "GET ALL VIDEOS",
    );
    return responseIs;
  }


}