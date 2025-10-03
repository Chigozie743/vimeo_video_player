import 'package:dartz/dartz.dart';
import 'package:video_player_App/core/failures/failures.dart';
import 'package:video_player_App/models/videos/body/all_videos_params.dart';
import 'package:video_player_App/models/videos/response/all_videos_model.dart';

abstract class VideoRepository {
  Future<Either<Failure, AllVideosModel?>>
    getAllVideos(GetAllVideosParams functionParam);
}