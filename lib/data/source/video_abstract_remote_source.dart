import 'package:video_player_App/models/videos/body/all_videos_params.dart';
import 'package:video_player_App/models/videos/response/all_videos_model.dart';

abstract class VideoRemoteDataSource {
  Future<AllVideosModel?> getAllVideos(
      GetAllVideosParams functionParam);
      
}