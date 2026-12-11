import 'package:cached_network_image/cached_network_image.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/appointment/appointment_request.dart';
import 'package:doctor_flutter/screen/image_preview_screen/image_preview_screen.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/const_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AttachmentCard extends StatelessWidget {
  final List<Documents>? doc;

  const AttachmentCard({Key? key, this.doc}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return doc == null || doc!.isEmpty
        ? const SizedBox()
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 10),
                child: Text(S.current.attachments, style: SectionStyle.title),
              ),
              Container(
                height: 100,
                margin: const EdgeInsets.only(bottom: 12),
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: doc?.length ?? 0,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        Get.dialog(ImagePreviewScreen(
                            imageUrl: '${doc?[index].image}'));
                      },
                      child: Container(
                        padding: const EdgeInsetsDirectional.only(end: 10),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: CachedNetworkImage(
                            imageUrl:
                                '${ConstRes.itemBaseURL}${doc?[index].image}',
                            height: 100,
                            width: 100,
                            fit: BoxFit.cover,
                            errorWidget: (context, url, error) {
                              return Container(
                                height: 100,
                                width: 100,
                                color: ColorRes.whiteSmoke,
                                child: const Icon(
                                    Icons.image_not_supported_rounded,
                                    color: ColorRes.textMuted),
                              );
                            },
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
  }
}
