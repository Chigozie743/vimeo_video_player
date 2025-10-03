import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video_player_App/state/videos/video_notifier.dart';
import 'package:video_player_App/state/videos/video_state.dart';

final allVideoNotifierProvider =
    StateNotifierProvider<GetAllVideosStateNotifier, GetAllVideosState>(
  (ref) => GetAllVideosStateNotifier(ref),
);