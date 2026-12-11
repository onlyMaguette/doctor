import 'package:doctor_flutter/common/custom_ui.dart';
import 'package:doctor_flutter/common/settings_filed_top_bar.dart';
import 'package:doctor_flutter/common/top_bar_area.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/doctorProfile/registration/registration.dart';
import 'package:doctor_flutter/screen/service_location_screen/service_location_screen_controller.dart';
import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ServiceLocationScreen extends StatelessWidget {
  const ServiceLocationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ServiceLocationScreenController());
    return Scaffold(
      backgroundColor: ColorRes.background,
      body: Column(
        children: [
          TopBarArea(title: S.current.serviceLocations),
          SettingsFiledTopBar(
              title1: S.current.addHospitalsWhereYouEtc,
              title2: S.current.thisHelpsPatientsToEtc),
          GetBuilder(
            init: controller,
            builder: (context) {
              return controller.isLoading
                  ? CustomUi.loaderWidget()
                  : _serviceLocationList(controller: controller);
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => controller.navigatePage(
          apiType: 1,
        ),
        backgroundColor: ColorRes.primary,
        child: const Icon(
          Icons.add_rounded,
          color: ColorRes.white,
          size: 30,
        ),
      ),
    );
  }

  Widget _serviceLocationList(
      {required ServiceLocationScreenController controller}) {
    return GetBuilder(
      init: controller,
      builder: (_) {
        return Expanded(
          child: controller.serviceLocation == null ||
                  controller.serviceLocation!.isEmpty
              ? CustomUi.noData(
                  message: '${S.current.no} ${S.current.servicesLocation}',
                  icon: Icons.location_on_rounded)
              : ListView.builder(
                  itemCount: controller.serviceLocation?.length ?? 0,
                  padding: EdgeInsets.only(
                      top: 4,
                      bottom: MediaQuery.paddingOf(Get.context!).bottom + 96),
                  itemBuilder: (context, index) {
                    ServiceLocations? data = controller.serviceLocation?[index];
                    return Container(
                      decoration: SectionStyle.decoration,
                      margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                      padding: const EdgeInsets.fromLTRB(14, 12, 4, 12),
                      child: Row(
                        children: [
                          const AppIconBadge(
                              icon: Icons.local_hospital_rounded),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  data?.hospitalTitle ?? '',
                                  style: const TextStyle(
                                    fontFamily: FontRes.bold,
                                    fontSize: 15,
                                    color: ColorRes.ink,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    const Icon(Icons.place_outlined,
                                        size: 14, color: ColorRes.textMuted),
                                    const SizedBox(width: 4),
                                    Expanded(
                                      child: Text(
                                        data?.hospitalAddress ?? '',
                                        style: const TextStyle(
                                          fontSize: 13,
                                          color: ColorRes.textSecondary,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          PopUpMenuCustom(controller: controller, data: data),
                        ],
                      ),
                    );
                  },
                ),
        );
      },
    );
  }
}

class PopUpMenuCustom extends StatefulWidget {
  final ServiceLocationScreenController controller;
  final ServiceLocations? data;

  const PopUpMenuCustom({
    Key? key,
    required this.controller,
    this.data,
  }) : super(key: key);

  @override
  State<PopUpMenuCustom> createState() => _PopUpMenuCustomState();
}

class _PopUpMenuCustomState extends State<PopUpMenuCustom> {
  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
      icon: const Icon(Icons.more_vert_rounded, color: ColorRes.textMuted),
      onSelected: (value) {
        widget.controller.hospitalNameController =
            TextEditingController(text: widget.data?.hospitalTitle ?? '');
        widget.controller.hospitalAddressController =
            TextEditingController(text: widget.data?.hospitalAddress ?? '');

        if (value == 0) {
          widget.controller
              .navigatePage(apiType: 2, serviceLocations: widget.data);
        } else {
          widget.controller.addServiceLocationApiCall(
            type: 3,
            id: widget.data?.id,
          );
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: 0,
          child: Row(children: [
            const Icon(Icons.edit_rounded, size: 18, color: ColorRes.primary),
            const SizedBox(width: 10),
            Text(S.current.edit),
          ]),
        ),
        PopupMenuItem(
          value: 1,
          child: Row(children: [
            const Icon(Icons.delete_outline_rounded,
                size: 18, color: ColorRes.danger),
            const SizedBox(width: 10),
            Text(S.current.delete,
                style: const TextStyle(color: ColorRes.danger)),
          ]),
        ),
      ],
    );
  }
}
