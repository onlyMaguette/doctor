import 'package:doctor_flutter/common/ink_surface.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/screen/appointment_screen/widget/select_month_dialog.dart';
import 'package:doctor_flutter/screen/earning_report_screen/earning_report_screen_controller.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/update_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class ChartBox extends StatelessWidget {
  final EarningReportScreenController controller;

  const ChartBox({Key? key, required this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1 / 0.72,
      child: Container(
        margin: const EdgeInsets.fromLTRB(20, 12, 20, 16),
        padding: const EdgeInsets.fromLTRB(16, 16, 10, 8),
        decoration: SectionStyle.decoration,
        child: Column(
          children: [
            Row(
              children: [
                GetBuilder(
                    init: controller,
                    builder: (context) {
                      return Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(S.current.earningPerDay,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    color: ColorRes.textSecondary,
                                    fontFamily: FontRes.medium,
                                    fontSize: 12.5)),
                            const SizedBox(height: 2),
                            Text(
                              "$dollar${controller.thisMonthEarning}",
                              style: const TextStyle(
                                  color: ColorRes.ink,
                                  fontFamily: FontRes.extraBold,
                                  fontSize: 22),
                            ),
                          ],
                        ),
                      );
                    }),
                const SizedBox(width: 8),
                InkSurface(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) => SelectMonthDialog(
                        onDoneClick: controller.onDoneClick,
                        month: controller.month,
                        year: controller.year,
                      ),
                    );
                  },
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                  decoration: BoxDecoration(
                    color: ColorRes.primarySoft,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.calendar_month_rounded,
                          size: 17, color: ColorRes.primary),
                      const SizedBox(
                        width: 4,
                      ),
                      GetBuilder(
                          init: controller,
                          builder: (context) {
                            return Text(
                              " ${DateFormat(mmmm, 'en').format(DateTime(controller.year, controller.month))} ${controller.year}",
                              style: const TextStyle(
                                  fontSize: 13.5,
                                  fontFamily: FontRes.bold,
                                  color: ColorRes.primary),
                            );
                          }),
                      const Icon(Icons.keyboard_arrow_down_rounded,
                          size: 18, color: ColorRes.primary),
                    ],
                  ),
                )
              ],
            ),
            Expanded(
              child: GetBuilder<EarningReportScreenController>(
                init: controller,
                builder: (controller) {
                  return SfCartesianChart(
                    borderColor: Colors.transparent,
                    plotAreaBorderWidth: 0,
                    primaryYAxis: NumericAxis(
                      name: S.current.purchase,
                      axisLine: const AxisLine(width: 0),
                      majorTickLines: const MajorTickLines(size: 0),
                      majorGridLines: MajorGridLines(
                          width: 1,
                          color: ColorRes.border.withValues(alpha: 0.8),
                          dashArray: const <double>[4, 4]),
                      labelStyle: const TextStyle(
                          color: ColorRes.textMuted,
                          fontSize: 10.5,
                          fontFamily: FontRes.medium),
                    ),
                    series: <CartesianSeries>[
                      SplineAreaSeries<SalesData, int>(
                        dataSource: controller.chartData,
                        xAxisName: S.current.sale,
                        yAxisName: S.current.purchase,
                        xValueMapper: (SalesData data, _) => data.x,
                        yValueMapper: (SalesData data, _) => data.y,
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            ColorRes.primary.withValues(alpha: 0.28),
                            ColorRes.primary.withValues(alpha: 0.0)
                          ],
                        ),
                        borderColor: ColorRes.primary,
                        borderWidth: 2.5,
                        animationDuration: 900,
                        isVisibleInLegend: false,
                        markerSettings: const MarkerSettings(
                            shape: DataMarkerType.circle,
                            borderColor: ColorRes.primary,
                            height: 6,
                            width: 6,
                            borderWidth: 2,
                            color: ColorRes.white,
                            isVisible: true),
                      ),
                    ],
                    primaryXAxis: CategoryAxis(
                      name: S.current.sale,
                      edgeLabelPlacement: EdgeLabelPlacement.shift,
                      majorGridLines: const MajorGridLines(width: 0),
                      axisLine: const AxisLine(color: ColorRes.border),
                      majorTickLines: const MajorTickLines(size: 0),
                      axisLabelFormatter: (axisLabelRenderArgs) {
                        return ChartAxisLabel(
                          axisLabelRenderArgs.text,
                          const TextStyle(
                            color: ColorRes.textMuted,
                            fontSize: 10.5,
                            fontFamily: FontRes.medium,
                          ),
                        );
                      },
                    ),
                    tooltipBehavior: TooltipBehavior(
                      enable: true,
                      activationMode: ActivationMode.singleTap,
                      color: ColorRes.ink,
                      animationDuration: 600,
                      duration: 1500,
                      canShowMarker: true,
                      elevation: 5,
                      header: S.current.earningPerDay,
                      tooltipPosition: TooltipPosition.auto,
                      shadowColor: Colors.transparent,
                      format: chartFormat,
                      textStyle: const TextStyle(
                        fontFamily: FontRes.semiBold,
                        fontSize: 13,
                        color: ColorRes.white,
                      ),
                    ),
                    zoomPanBehavior: ZoomPanBehavior(
                      enablePinching: true,
                      zoomMode: ZoomMode.x,
                      enablePanning: true,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
