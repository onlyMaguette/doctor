import 'package:doctor_flutter/common/ink_surface.dart';
import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/common_fun.dart';
import 'package:doctor_flutter/common/custom_ui.dart';
import 'package:doctor_flutter/common/text_button_custom.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/appointment_slot/appointment_slot.dart';
import 'package:doctor_flutter/model/doctorProfile/registration/registration.dart';
import 'package:doctor_flutter/service/api_service.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AddSlotDialog extends StatefulWidget {
  final int daysIndex;
  final List<AppointmentSlot> appointmentSlot;

  const AddSlotDialog(
      {super.key, required this.daysIndex, required this.appointmentSlot});

  @override
  State<AddSlotDialog> createState() => _AddSlotDialogState();
}

class _AddSlotDialogState extends State<AddSlotDialog> {
  String time = DateFormat('hh:mm a').format(DateTime.now());
  String slotTime = DateFormat('HHmm', 'en').format(DateTime.now());
  String slotLimit = '1';

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 32),
      child: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.fromLTRB(22, 24, 22, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const AppIconBadge(icon: Icons.more_time_rounded, size: 56),
              const SizedBox(height: 14),
              Text(
                '${S.current.addSlot} (${CommonFun.getDays(widget.daysIndex)})',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: FontRes.bold,
                  fontSize: 18,
                  color: ColorRes.ink,
                ),
              ),
              const SizedBox(height: 22),
              Text(
                S.of(context).selectTime,
                style: const TextStyle(
                  fontFamily: FontRes.semiBold,
                  fontSize: 13.5,
                  color: ColorRes.textSecondary,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              InkSurface(
                onTap: () {
                  showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  ).then((value) {
                    if (value != null) {
                      DateTime now = DateTime.now();
                      time = DateFormat('hh:mm a', 'en').format(DateTime(
                          now.year,
                          now.month,
                          now.day,
                          value.hour,
                          value.minute));
                      slotTime = DateFormat('HHmm', 'en').format(DateTime(
                          now.year,
                          now.month,
                          now.day,
                          value.hour,
                          value.minute));
                      setState(() {});
                    }
                  });
                },
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: 45,
                width: 150,
                decoration: BoxDecoration(
                    color: ColorRes.silverChalice.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8)),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    children: [
                      const Icon(Icons.schedule_rounded,
                          color: ColorRes.primary, size: 22),
                      const SizedBox(
                        width: 15,
                      ),
                      Text(
                        time,
                        style: const TextStyle(
                            fontFamily: FontRes.bold,
                            fontSize: 16,
                            color: ColorRes.ink),
                      )
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                S.of(context).slotLimit,
                style: const TextStyle(
                  fontFamily: FontRes.semiBold,
                  fontSize: 13.5,
                  color: ColorRes.textSecondary,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Container(
                height: 50,
                width: 150,
                decoration: BoxDecoration(
                    color: ColorRes.silverChalice.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8)),
                padding: const EdgeInsets.symmetric(horizontal: 15),
                alignment: Alignment.center,
                child: DropdownButton<String>(
                  isExpanded: true,
                  menuMaxHeight: 150,
                  value: slotLimit,
                  icon: const Icon(Icons.keyboard_arrow_down_rounded,
                      color: ColorRes.primary),
                  elevation: 16,
                  borderRadius: BorderRadius.circular(14),
                  alignment: Alignment.center,
                  style: const TextStyle(
                      fontFamily: FontRes.bold,
                      fontSize: 16,
                      color: ColorRes.ink),
                  dropdownColor: ColorRes.white,
                  underline: const SizedBox(),
                  onChanged: (String? value) {
                    slotLimit = value ?? '1';
                    setState(() {});
                  },
                  items: CommonFun.getSlotsBookingLimit
                      .map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      alignment: Alignment.center,
                      child: Text(
                        value,
                        style: const TextStyle(
                            fontFamily: FontRes.semiBold,
                            fontSize: 15,
                            color: ColorRes.smokeyGrey),
                        textAlign: TextAlign.center,
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 24),
              TextButtonCustom(
                onPressed: () {
                  CustomUi.loader();
                  ApiService.instance
                      .addAppointmentSlots(
                          time: slotTime,
                          weekday: widget.daysIndex,
                          bookingLimit: slotLimit)
                      .then((value) {
                    Get.back();
                    Get.back();
                    if (value.status == true) {
                      Slots? s = value.data?.last;
                      widget.appointmentSlot[widget.daysIndex - 1].time.add(s);
                    } else {
                      CustomUi.snackBar(
                          message: value.message,
                          iconData: Icons.laptop_chromebook_rounded);
                    }
                  });
                },
                title: S.current.submit,
                titleColor: ColorRes.white,
                backgroundColor: ColorRes.tuftsBlue,
              )
            ],
          ),
        ),
      ),
    );
  }
}
