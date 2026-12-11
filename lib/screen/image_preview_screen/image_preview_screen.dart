import 'package:cached_network_image/cached_network_image.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/const_res.dart';
import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/utils/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:photo_view/photo_view.dart';

class ImagePreviewScreen extends StatelessWidget {
  final String? imageUrl;

  const ImagePreviewScreen({Key? key, required this.imageUrl})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.lightIcons,
      child: Scaffold(
        backgroundColor: ColorRes.black,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsetsDirectional.only(
                    start: 16, top: 8, bottom: 8),
                child: AppCircleButton(
                  icon: Icons.arrow_back_rounded,
                  background: ColorRes.white.withValues(alpha: 0.14),
                  iconColor: ColorRes.white,
                  onTap: () => Get.back(),
                ),
              ),
            ),
            Expanded(
              child: PhotoView(
                imageProvider: CachedNetworkImageProvider(
                  '${ConstRes.itemBaseURL}$imageUrl',
                ),
                filterQuality: FilterQuality.high,
                backgroundDecoration:
                    const BoxDecoration(color: ColorRes.black),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
