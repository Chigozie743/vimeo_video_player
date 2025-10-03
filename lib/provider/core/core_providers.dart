// provider to create the instant and for dependency injection

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video_player_App/core/network_info/network_info.dart';
import 'package:video_player_App/core/network_request/network_request.dart';
import 'package:video_player_App/core/network_retry/network_retry.dart';

final networkInfoProvider = Provider<NetworkInfo>((ref) => NetworkInfoImpl());
final networkRequestProvider =
    Provider<NetworkRequest>((ref) => NetworkRequestImpl());
final networkRetryProvider =
    Provider<NetworkRetry>((ref) => NetworkRetryImpl());
