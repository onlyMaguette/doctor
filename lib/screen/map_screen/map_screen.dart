import 'package:doctor_flutter/common/top_bar_area.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/screen/map_screen/map_screen_controller.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapScreen extends StatelessWidget {
  final double? latitude;
  final double? longitude;

  const MapScreen({
    Key? key,
    this.latitude,
    this.longitude,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.put(MapScreenController(LatLng(latitude ?? -1, longitude ?? -1)));
    return Scaffold(
      body: GetBuilder(
          init: controller,
          builder: (context) {
            return Column(
              children: [
                TopBarArea(title: S.current.mapScreen),
                Expanded(
                  child: Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      GoogleMap(
                        onTap: (argument) {
                          controller.getCameraPosition(
                              latitude: argument.latitude,
                              longitude: argument.longitude);
                        },
                        initialCameraPosition: CameraPosition(
                          target: LatLng(controller.lng.latitude,
                              controller.lng.longitude),
                          zoom: 14.4746,
                        ),
                        markers: Set<Marker>.of(controller.markers.toSet()),
                        mapType: MapType.normal,
                        myLocationEnabled: true,
                        compassEnabled: false,
                        zoomControlsEnabled: false,
                        myLocationButtonEnabled: false,
                        onMapCreated: (GoogleMapController c) {
                          controller.mapController.complete(c);
                        },
                      ),
                      SafeArea(
                        top: false,
                        minimum: const EdgeInsets.only(bottom: 16),
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: AppPrimaryButton(
                            title: S.current.done,
                            icon: Icons.check_rounded,
                            expand: false,
                            height: 52,
                            onTap: controller.onDoneClick,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ],
            );
          }),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          controller.getUserCurrentLocation().then((value) async {
            controller.getCameraPosition(
                latitude: value.latitude, longitude: value.longitude);
          });
        },
        backgroundColor: ColorRes.white,
        foregroundColor: ColorRes.primary,
        tooltip: S.current.mapScreen,
        child: const Icon(Icons.my_location_rounded),
      ),
    );
  }
}
