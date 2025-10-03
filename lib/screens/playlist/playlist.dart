import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:video_player_App/constants/utils/color_constants.dart';
import 'package:video_player_App/constants/utils/nav_constants.dart';
import 'package:video_player_App/constants/widgets/text_widget.dart';
import 'package:video_player_App/core/api_calls/all_api_calls.dart';
import 'package:video_player_App/models/videos/body/all_videos_params.dart';
import 'package:video_player_App/models/videos/response/all_videos_model.dart';
import 'package:video_player_App/provider/state_notifier/video_state_notifier.dart';
import 'package:video_player_App/screens/playlist/playlist_widget.dart';
import 'package:video_player_App/screens/test.dart';
import 'package:video_player_App/screens/url_launch.dart';
import 'package:video_player_App/screens/video_player_screen/video_player_screen.dart';
import 'package:video_player_App/state/videos/video_state.dart';

class PlayListScreen extends ConsumerStatefulWidget {
  const PlayListScreen({super.key});

  @override
  ConsumerState<PlayListScreen> createState() => _PlayListScreenState();
}

class _PlayListScreenState extends ConsumerState<PlayListScreen> {

  final RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  int reloadTime = 0;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    reloadTime = 0;
    callNotiData();
  }

  callNotiData() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      AllApiCalls.callAllVideos(ref, context);
    });
  }

  void _onRefresh() async {
    if (reloadTime <= 2) {
      ref
          .read(allVideoNotifierProvider.notifier)
          .getAllVideos(
              GetAllVideosParams(id: 181173766, perPage: 10));
    }
    _refreshController.refreshCompleted();
  }

  void _onLoading() async {
    if (mounted) {
      setState(() {
        reloadTime++;
      });
    }
    _refreshController.loadComplete();
  }

  String formatDuration(int seconds) {
  final hours = seconds ~/ 3600;
  final minutes = (seconds % 3600) ~/ 60;
  final secs = seconds % 60;
  if (hours > 0) {
    return '${hours.toString()}:${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  } else {
    return '${minutes.toString()}:${secs.toString().padLeft(2, '0')}';
  }
}


  List<AllVideosDatum>? allVideo = [];
  List<Pictures>? allPictures = [];
  List<AllVideosModel>? allPlayer = [];

  @override
  Widget build(BuildContext context) {
    final videosState =
        ref.watch(allVideoNotifierProvider);
    if (videosState is GetAllVideosSuccessState) {
      allVideo = videosState.successData!.data ?? [];
    } 

    return Scaffold(
      appBar: AppBar(
        title: VideoPlayerText(
          text: "Videos",
          fontSize: 16.sp,
          textColor: VideoPlayerColors.whiteText,
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 25.sp),
            child: Icon(
              Icons.more_horiz,
              size: 22.sp,
              color: VideoPlayerColors.whiteText,
            ),
          ),
        ],
        centerTitle: true,
        backgroundColor: VideoPlayerColors.thickDarkBackground,
      ),
      body: SmartRefresher(
        controller: _refreshController,
          onRefresh: _onRefresh,
          onLoading: _onLoading,
          enablePullUp: true,
          header: const ClassicHeader(
            releaseText: '',
            completeText: '',
            releaseIcon: CircularProgressIndicator(
              color: Colors.green,
            ),
          ),
        child: SafeArea(
          child: Container(
            decoration: BoxDecoration(
              color: VideoPlayerColors.lightDarkBackground,
              border: Border.all(
                color: Colors.blueGrey,
                width: 0.3.sp
              ),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30.r),
                topRight: Radius.circular(30.r)
              ),
            ),
            padding: EdgeInsets.symmetric(vertical: 1.sp, horizontal: 1.sp),
            margin: EdgeInsets.symmetric(vertical: 1.sp, horizontal: 15.sp),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: EdgeInsets.only(
                  top: 15.sp, left: 15.sp, right: 15.sp),
                child: Column(
                  children: [
                    if(videosState is GetAllVideosLoadingState) ...[
                      const CircularProgressIndicator(color: Colors.green,)
                    ] else if(videosState is GetAllVideosSuccessState &&
                        videosState.successData!.data!.isEmpty) ...[
                      VideoPlayerText(
                        text: "No videos found",
                        fontSize: 16.sp,
                        textColor: VideoPlayerColors.whiteText,
                      )
                    ] else if(videosState is GetAllVideosFailureState) ...[
                      VideoPlayerText(
                        text: "Fetching Video Failed",
                        fontSize: 16.sp,
                        textColor: VideoPlayerColors.whiteText,
                      )
                    ] else ...[
                      Flexible(
                      child: ListView.builder(
                        itemCount: allVideo!.length,
                        itemBuilder: (context, index) {
                              AllVideosDatum video = allVideo![index];
                          return Column(
                            children: [
                              SizedBox(height: 10.sp),
                              PlayListWidget(
                                onTap: (){
                                  nextScreen(context, LaunchURL(
                                    producerImage: video.user!.pictures!.baseLink!, 
                                    producerName: video.user!.name!,
                                    title: video.name!,
                                    timeCreated: "11 months ago",
                                    duration: formatDuration(video.duration!),
                                    views: "856k views",
                                    url: video.playerEmbedUrl ?? "",
                                  ));
                                  // nextScreen(context, VideoPlayerScreen(
                                  //   producerImage: video.user!.pictures!.baseLink!, 
                                  //   producerName: video.user!.name!,
                                  //   title: video.name!,
                                  //   timeCreated: "11 months ago",
                                  //   duration: formatDuration(video.duration!),
                                  //   views: "856k views",
                                  //   url: video.playerEmbedUrl ?? "",
                                  // ));
                                },
                                producerImage: video.user!.pictures!.baseLink!, 
                                producerName: video.user!.name!,
                                thumpnail: video.pictures!.baseLink!,
                                title: video.name!,
                                timeCreated: "11 months ago",
                                duration: formatDuration(video.duration!),
                                views: "856k views",
                              ),
              
                              SizedBox(height: 5.sp),
              
                              Divider(
                                thickness: 2.5.sp,
                                color: VideoPlayerColors.thickDarkBackground,
                              ),
                            ],
                          );
                        }
                      ),
                    ),
                    ]
                    
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}