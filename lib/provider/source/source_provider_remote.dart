

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video_player_App/data/source/video_abstract_remote_source.dart';
import 'package:video_player_App/data/source/video_remote_source_impl.dart';
import 'package:video_player_App/provider/core/core_providers.dart';

final videoRemoteSourceProvider =
    Provider<VideoRemoteDataSource>((ref) => VideoRemoteDataSourceImpl(
          networkRequest: ref.read(networkRequestProvider),
          networkRetry: ref.read(networkRetryProvider),
        ));