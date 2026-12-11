import 'package:doctor_flutter/screen/shimmer_screen/shimmer_screen.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppointmentShimmer extends StatelessWidget {
  const AppointmentShimmer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 4,
      physics: const ClampingScrollPhysics(),
      padding: const EdgeInsets.only(top: 4),
      itemBuilder: (context, index) => Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
            color: ColorRes.white,
            border: Border.all(color: ColorRes.border),
            borderRadius: BorderRadius.circular(20)),
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            ShimmerScreen.rectangular(
              height: 72,
              width: 72,
              shapeBorder: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
            ),
            const SizedBox(width: 14),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShimmerScreen.rectangular(
                  height: 16,
                  width: Get.width / 2.6,
                  shapeBorder: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                const SizedBox(height: 10),
                ShimmerScreen.rectangular(
                  height: 12,
                  width: Get.width / 3.6,
                  shapeBorder: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
              ],
            ),
            const Spacer(),
            const ShimmerScreen.circular(height: 42, width: 42)
          ],
        ),
      ),
    );
  }
}
