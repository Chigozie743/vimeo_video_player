// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video_player_App/models/videos/body/all_videos_params.dart';
import 'package:video_player_App/provider/state_notifier/video_state_notifier.dart';
import 'package:video_player_App/state/videos/video_state.dart';

class AllApiCalls {
  static int apiCalled = 0;
  static int numberOfCalls = 0;
  static resetData() {
    apiCalled = 0;
    numberOfCalls = 0;
  }

  static callAllVideos(WidgetRef ref, BuildContext context) {
    final userDataState = ref.watch(allVideoNotifierProvider);
    if (userDataState is! GetAllVideosSuccessState) {
      ref
          .read(allVideoNotifierProvider.notifier)
          .getAllVideos(
              GetAllVideosParams(id: 181173766, perPage: 10));
      numberOfCalls += 1;
    }
  }
}
