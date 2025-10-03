import 'dart:developer';
import 'package:flick_video_player/flick_video_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:video_player/video_player.dart';
import 'package:video_player_App/constants/utils/color_constants.dart';
import 'package:video_player_App/constants/widgets/text_widget.dart';
import 'package:vimeo_video_player/vimeo_video_player.dart';

class VideoPlayerScreen extends StatefulWidget {
  const VideoPlayerScreen({
    required this.producerImage,
    required this.producerName,
    required this.timeCreated,
    required this.duration,
    required this.title,
    required this.views,
    required this.url,
    super.key});

    final String producerImage;
  final String producerName;
  final String timeCreated;
  final String duration;
  final String title;
  final String views;
  final String url;

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {

  late FlickManager flickManager;
  //String url = "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4";
  // String urlTest = "https://player.vimeo.com/video/734987357?h=bc16aa5317";

  @override
void initState() {
  super.initState();

  final videoUrl = widget.url;
  log('Initializing video with URL: $videoUrl');

  flickManager = FlickManager(
    videoPlayerController: VideoPlayerController.networkUrl(
      Uri.parse(videoUrl),
    )..initialize().then((_) {
        setState(() {}); // Refresh to reflect initialized player
      }).catchError((error) {
        log('Error initializing video player: $error');
      }),
  );
}

  

  // @override
  // void initState() {
  //   super.initState();
  //   flickManager = FlickManager(
  //     videoPlayerController:
  //         VideoPlayerController.networkUrl(Uri.parse(widget.url)),
  //   );
  //   //String url = widget.url;
  // }

  @override
  void dispose() {
    flickManager.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    log(widget.url);

    //print(flickManager.videoPlayerController.value.initialized);

    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(
                  top: 20.sp, left: 15.sp, bottom: 50.sp, right: 15.sp
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: (){
                        Navigator.pop(context);
                      },
                      child: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: VideoPlayerColors.whiteText,
                        size: 22.sp,
                      ),
                    ),
                    Icon(
                      Icons.more_vert,
                      size: 22.sp,
                      color: VideoPlayerColors.whiteText,
                    ),
                  ],
                ),
              ),

              Padding(
                padding: EdgeInsets.all(15.sp),
                child: Column(
                  children: [

                  //  Center(
                  //    child: VimeoVideoPlayer(
                  //       url: 'https://vimeo.com/737294391',
                  //       autoPlay: true,
                  //     ),
                  //  ),
                    
                    /////////////////////////////////////////////////////////////////////
                    /// PHASE 1: VIDEO STREAM
                    /////////////////////////////////////////////////////////////////////
                    Center(
                      child: FlickVideoPlayer(
                        flickManager: flickManager
                      ),
                    ),
                    SizedBox(height: 20.sp,),

                    //////////////////////////////////////////////////////////////////
                    /// PHASE 2: Producer image, Title, producer name, views and time created
                    /////////////////////////////////////////////////////////////////
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            //************ Producer image ***************/
                            Container(
                              width: 40.sp,
                              height: 40.sp,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: NetworkImage(widget.producerImage),
                                  fit: BoxFit.fill,
                                ),
                                borderRadius: BorderRadius.circular(100.r),
                                border: Border.all(color: Colors.black)
                              ),
                            ),
                            SizedBox(width: 10.sp),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                //************ Title ***************/
                                SizedBox(
                                  width: 200.sp,
                                  child: VideoPlayerText(
                                    text: widget.title,
                                    fontSize: 15.sp,
                                    maxLines: 2,
                                    fontWeight: FontWeight.w400,
                                    textColor: VideoPlayerColors.whiteText,
                                  ),
                                ),
                                SizedBox(height: 5.sp),
                        
                                Row(
                                  children: [
                                    //************ Producer name ***************/
                                    VideoPlayerText(
                                      text: widget.producerName,
                                      fontSize: 11.sp,
                                      fontWeight: FontWeight.w400,
                                      textColor: Colors.grey,
                                    ),
                                    SizedBox(width: 5.sp,),

                                    Icon(
                                      Icons.circle_rounded,
                                      color: Colors.grey,
                                      size: 4.sp,
                                    ),
                                    SizedBox(width: 5.sp,),

                                    //************ Views ***************/
                                    VideoPlayerText(
                                      text: widget.views,
                                      fontSize: 11.sp,
                                      fontWeight: FontWeight.w400,
                                      textColor: Colors.grey,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                    
                        //////////////////////////////////////////////
                        Container(
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 228, 22, 8),
                            borderRadius: BorderRadius.circular(30.r)
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(10.sp),
                            child: VideoPlayerText(
                              text: "Subscribe",
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w500,
                              textColor: VideoPlayerColors.whiteText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}