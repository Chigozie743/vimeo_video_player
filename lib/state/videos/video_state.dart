import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:video_player_App/core/failures/failures.dart';
import 'package:video_player_App/models/videos/response/all_videos_model.dart';

part 'video_state.freezed.dart';

@freezed
class GetAllVideosState with _$GetAllVideosState {
  const factory GetAllVideosState.initial() =
      GetAllVideosInitial;
  const factory GetAllVideosState.loading() =
      GetAllVideosLoadingState;
  const factory GetAllVideosState.failure(Failure failure) =
      GetAllVideosFailureState;
  const factory GetAllVideosState.success(
          AllVideosModel? successData) =
      GetAllVideosSuccessState;
}