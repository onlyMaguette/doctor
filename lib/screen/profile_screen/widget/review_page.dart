import 'package:doctor_flutter/common/brand.dart';
import 'package:doctor_flutter/common/common_fun.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/doctorProfile/registration/registration.dart';
import 'package:doctor_flutter/model/review/review.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class ReviewPage extends StatelessWidget {
  final List<ReviewData>? reviewData;
  final DoctorData? doctorData;
  final ScrollController reviewScrollController;

  const ReviewPage({
    Key? key,
    this.reviewData,
    this.doctorData,
    required this.reviewScrollController,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          margin: const EdgeInsets.fromLTRB(20, 4, 20, 0),
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: [
                ColorRes.warningSoft,
                ColorRes.warningSoft.withValues(alpha: 0.4)
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            children: [
              Text(
                '${doctorData?.rating?.toStringAsFixed(1).toString().replaceAll('0.0', '0')}',
                style: const TextStyle(
                    fontSize: 38,
                    color: ColorRes.ink,
                    fontFamily: FontRes.extraBold,
                    height: 1.1),
              ),
              const SizedBox(
                height: 5,
              ),
              RatingBarIndicator(
                rating: doctorData?.rating?.toDouble() ?? 0.0,
                itemBuilder: (context, index) => const Icon(
                  Icons.star_rounded,
                  color: ColorRes.fadedOrange,
                ),
                itemCount: 5,
                itemSize: 26,
                direction: Axis.horizontal,
              ),
              const SizedBox(
                height: 5,
              ),
              Text(
                '${reviewData?.length ?? 0} ${S.current.ratings}',
                style: const TextStyle(
                    fontSize: 13,
                    color: ColorRes.textSecondary,
                    fontFamily: FontRes.medium),
              ),
            ],
          ),
        ),
        const SizedBox(
          height: 12,
        ),
        ListView.builder(
          controller: reviewScrollController,
          primary: false,
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          itemCount: reviewData?.length ?? 0,
          itemBuilder: (context, index) {
            ReviewData? data = reviewData?[index];
            return Container(
              margin: const EdgeInsets.fromLTRB(20, 0, 20, 10),
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 4),
              decoration: SectionStyle.decoration,
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppAvatar(
                          name: data?.user?.fullname,
                          image: data?.user?.profileImage,
                          size: 46,
                          radius: 15),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    data?.user?.fullname ?? S.current.unKnown,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontFamily: FontRes.bold,
                                      color: ColorRes.ink,
                                    ),
                                  ),
                                ),
                                Text(
                                  CommonFun.timeAgo(DateTime.parse(
                                          data?.createdAt ?? '2023-03-01')
                                      .toLocal()),
                                  style: const TextStyle(
                                      fontSize: 11.5,
                                      color: ColorRes.textMuted,
                                      fontFamily: FontRes.medium),
                                )
                              ],
                            ),
                            const SizedBox(
                              height: 2,
                            ),
                            RatingBarIndicator(
                              rating: data?.rating?.toDouble() ?? 0.0,
                              itemBuilder: (context, index) => const Icon(
                                Icons.star_rounded,
                                color: ColorRes.fadedOrange,
                              ),
                              itemCount: 5,
                              itemSize: 16,
                              direction: Axis.horizontal,
                            ),
                            const SizedBox(
                              height: 3,
                            ),
                            Text(
                              data?.comment ?? '',
                              style: const TextStyle(
                                  fontSize: 13.5,
                                  color: ColorRes.textSecondary,
                                  height: 1.45,
                                  fontFamily: FontRes.regular),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  const SizedBox.shrink()
                ],
              ),
            );
          },
        )
      ],
    );
  }
}
