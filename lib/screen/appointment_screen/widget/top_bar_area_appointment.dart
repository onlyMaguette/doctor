import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/screen/appointment_screen/appointment_screen_controller.dart';
import 'package:doctor_flutter/utils/app_theme.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/update_res.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

/// En-tête de l'onglet Rendez-vous : grand titre + sélecteur de mois.
/// Gère la zone de sécurité haute.
class TopBarAreaAppointment extends StatelessWidget {
  final AppointmentScreenController controller;

  const TopBarAreaAppointment({Key? key, required this.controller})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.lightIcons,
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 14, 16, 10),
        child: SafeArea(
          bottom: false,
          child: Row(
            children: [
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    S.current.appointments,
                    maxLines: 1,
                    style: const TextStyle(
                      color: ColorRes.white,
                      fontFamily: FontRes.extraBold,
                      fontSize: 28,
                      letterSpacing: -0.6,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Material(
                color: ColorRes.white.withValues(alpha: 0.12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                  side:
                      BorderSide(color: ColorRes.white.withValues(alpha: 0.18)),
                ),
                child: InkWell(
                  onTap: controller.onAppointmentBoxTap,
                  borderRadius: BorderRadius.circular(30),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.calendar_month_rounded,
                            size: 18, color: ColorRes.white),
                        const SizedBox(width: 8),
                        GetBuilder(
                            id: kAppointmentDateChange,
                            init: controller,
                            builder: (context) {
                              return Text(
                                toBeginningOfSentenceCase(DateFormat.yMMM()
                                    .format(DateTime(
                                        controller.year, controller.month))),
                                style: const TextStyle(
                                    fontSize: 14,
                                    fontFamily: FontRes.bold,
                                    color: ColorRes.white),
                              );
                            }),
                        const SizedBox(width: 4),
                        const Icon(Icons.keyboard_arrow_down_rounded,
                            size: 18, color: ColorRes.white),
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
