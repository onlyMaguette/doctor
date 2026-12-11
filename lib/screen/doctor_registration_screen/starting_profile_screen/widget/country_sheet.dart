import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/safe_area_res.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/countries/countries.dart';
import 'package:doctor_flutter/screen/doctor_registration_screen/starting_profile_screen/starting_profile_screen_controller.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CountrySheet extends StatelessWidget {
  final List<Country> country;
  final Function(String name) onCountryChange;
  final TextEditingController controller;
  final Function(Country countryName) onCountryTap;
  final StartingProfileScreenController screenController;

  const CountrySheet(
      {Key? key,
      required this.country,
      required this.onCountryChange,
      required this.onCountryTap,
      required this.controller,
      required this.screenController})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: screenController,
      builder: (c) => SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.75,
        child: SheetSafeArea(
          padding: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: AppSheetHeader(
                    title: S.current.selectCountry, onClose: () => Get.back()),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                child: TextField(
                  controller: controller,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    hintText: S.of(context).searchCountryName,
                    prefixIcon: const Icon(Icons.search_rounded, size: 22),
                  ),
                  style: const TextStyle(
                      fontSize: 14.5,
                      color: ColorRes.textPrimary,
                      fontFamily: FontRes.medium),
                  onChanged: onCountryChange,
                ),
              ),
              Expanded(
                child: ListView.separated(
                  itemCount: country.length,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  separatorBuilder: (context, index) =>
                      const Divider(height: 1, indent: 8, endIndent: 8),
                  itemBuilder: (context, index) {
                    Country c = country[index];
                    return InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => onCountryTap(c),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 14),
                        child: Text(
                          c.countryName ?? '',
                          style: const TextStyle(
                            color: ColorRes.textPrimary,
                            fontSize: 14.5,
                            fontFamily: FontRes.semiBold,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
