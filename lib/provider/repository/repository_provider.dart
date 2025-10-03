import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video_player_App/data/repositories/video_repository.dart';
import 'package:video_player_App/data/repositories/video_repository_impl.dart';

final videoRepositoryProvider = Provider<VideoRepository>(
  (ref) => VideoRepositoryImpl(ref: ref),
);