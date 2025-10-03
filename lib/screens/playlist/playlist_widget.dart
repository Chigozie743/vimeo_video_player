import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:video_player_App/constants/utils/color_constants.dart';
import 'package:video_player_App/constants/widgets/text_widget.dart';

class PlayListWidget extends StatelessWidget {
  const PlayListWidget({
    required this.producerImage,
    required this.producerName,
    required this.timeCreated,
    required this.thumpnail,
    required this.duration,
    required this.title,
    required this.views,
    required this.onTap,
    super.key});

  final String producerImage;
  final String producerName;
  final String timeCreated;
  final String thumpnail;
  final String duration;
  final String title;
  final String views;
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      //height: 300.sp,
      child: Column(
        children: [

          //////////////////////////////////////////////////////////
          /// Video Thumpnail and Duration
          //////////////////////////////////////////////////////////
          Stack(
            alignment: AlignmentDirectional.bottomEnd,
            clipBehavior: Clip.none,
            children: [
              GestureDetector(
                onTap: () {
                  onTap();
                },
                child: Container(
                  width: 290.sp,
                  height: 280.sp,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(thumpnail),
                      fit: BoxFit.fill,
                    ),
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(color: Colors.black)
                  ),
                ),
              ),

              //************ Duration ***************/
              Positioned(
                right: 15.sp,
                bottom: 15.sp,
                child: ClipRect(
                  child: BackdropFilter(
                    filter: ui.ImageFilter.blur(
                      sigmaX: 2.5,
                      sigmaY: 2.5,
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.45),
                        borderRadius: BorderRadius.circular(6.r)
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 6.sp, vertical: 2.sp
                        ),
                        child: Text(
                          duration,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: Colors.grey,
                            fontWeight: FontWeight.w600
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10.sp,),

          //////////////////////////////////////////////////////////////////
          /// Producer image, Title, producer name, views and time created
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
                    width: 30.sp,
                    height: 30.sp,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(producerImage),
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
                        child: VideoPlayerText(
                          text: title,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w400,
                          textColor: VideoPlayerColors.whiteText,
                        ),
                      ),
                      //SizedBox(height: 10.sp),
              
                      Row(
                        children: [
                          //************ Producer name ***************/
                          VideoPlayerText(
                            text: producerName,
                            fontSize: 10.sp,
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
                            text: views,
                            fontSize: 10.sp,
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

                          //************ Time Created ***************/
                          VideoPlayerText(
                            text: timeCreated,
                            fontSize: 10.sp,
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
              Icon(
                Icons.more_vert,
                size: 21.sp,
                color: Colors.grey,
              ),
            ],
          ),
        ],
      ),
    );
  }
}