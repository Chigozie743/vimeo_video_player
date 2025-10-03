import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:video_player_App/constants/utils/color_constants.dart';
import 'package:video_player_App/constants/widgets/text_widget.dart';
import 'package:webview_flutter/webview_flutter.dart';


class LaunchURL extends StatefulWidget {
  const LaunchURL({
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
  State<LaunchURL> createState() => _LaunchURLState();
}

class _LaunchURLState extends State<LaunchURL> {
  bool isLoading = true;

  final videoController = WebViewController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    videoController
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {},
          onPageStarted: (String url) {
            bool isMounted = mounted;
            if (isMounted) {
              setState(() {
                isLoading = true;
              });
            }
          },
          onPageFinished: (String url) {
            bool isMounted = mounted;
            if (isMounted) {
              setState(() {
                isLoading = false;
              });
            }
          },
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) {
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url),
      );
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    log(widget.url);
    return Scaffold(
      backgroundColor: VideoPlayerColors.thickDarkBackground,
      appBar: AppBar(
        backgroundColor: VideoPlayerColors.thickDarkBackground,
        actions: <Widget>[
          Icon(
            Icons.more_vert,
            size: 22.sp,
            color: VideoPlayerColors.whiteText,
          ),
        ],
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: VideoPlayerColors.whiteText,
            size: 22.sp,
          ),
        ),
        title: VideoPlayerText(
          text: 'Video Player',
          fontSize: 16.sp,
          textColor: VideoPlayerColors.whiteText,
          fontWeight: FontWeight.w700,
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.only(
          top: 20.sp, left: 15.sp, bottom: 50.sp, right: 15.sp
        ),
        child: Column(
          children: [
            Center(
              child: SizedBox(
                width: size.width.sp,
                height: 400.sp,
                child: Stack(
                  children: [
                    WebViewWidget(
                      controller: videoController,
                    ),
                    if (isLoading) // Show a loading indicator while the page is loading
                    const Center(
                      child: CircularProgressIndicator(
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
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
    );
  }
}