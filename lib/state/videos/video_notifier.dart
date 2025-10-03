import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video_player_App/data/repositories/video_repository.dart';
import 'package:video_player_App/models/videos/body/all_videos_params.dart';
import 'package:video_player_App/provider/repository/repository_provider.dart';
import 'package:video_player_App/state/videos/video_state.dart';

class GetAllVideosStateNotifier
    extends StateNotifier<GetAllVideosState> {
  final VideoRepository _apiRepository;

  GetAllVideosStateNotifier(Ref ref)
      : _apiRepository = ref.read(videoRepositoryProvider),
        super(const GetAllVideosState.initial());

  Future<void> getAllVideos(
      GetAllVideosParams functionParam) async {
    state = const GetAllVideosState.loading();
    final checkApiOrError =
        await _apiRepository.getAllVideos(functionParam);
    state = checkApiOrError.fold(
      (l) => GetAllVideosState.failure(l),
      (r) => GetAllVideosState.success(r),
    );
  }

  void resetState() {
    state = const GetAllVideosState.initial();
  }
}