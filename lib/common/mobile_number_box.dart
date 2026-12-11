import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/safe_area_res.dart';
import 'dart:convert';
import 'dart:ui';

import 'package:country_flags/country_flags.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/countries/countries.dart';
import 'package:doctor_flutter/utils/asset_res.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/const_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class MobileNumberBox extends StatefulWidget {
  final Function(Country?) onSelectedCountry;
  final Country? selectedCountry;
  final bool isRadius;

  const MobileNumberBox(
      {Key? key,
      required this.onSelectedCountry,
      this.selectedCountry,
      this.isRadius = true})
      : super(key: key);

  @override
  State<MobileNumberBox> createState() => _MobileNumberBoxState();
}

class _MobileNumberBoxState extends State<MobileNumberBox> {
  Country? selectedCountry;

  @override
  void initState() {
    fetchSelectedCountry();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.bottomSheet(
          SizedBox(
            height: MediaQuery.sizeOf(context).height * 0.75,
            child: CountrySheet(
              onTap: (p0) {
                FocusManager.instance.primaryFocus?.unfocus();
                selectedCountry = p0;
                widget.onSelectedCountry.call(selectedCountry);
                setState(() {});
              },
            ),
          ),
          isScrollControlled: true,
        );
      },
      child: FittedBox(
        fit: BoxFit.none,
        alignment: Alignment.center,
        child: Container(
          height: 48,
          margin: const EdgeInsets.only(right: 10),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: ColorRes.primarySoft,
            borderRadius: !widget.isRadius
                ? null
                : const BorderRadiusDirectional.only(
                    bottomStart: Radius.circular(14),
                    topStart: Radius.circular(14),
                  ),
          ),
          child: Row(
            children: [
              CountryFlag.fromCountryCode(
                selectedCountry?.countryCode ?? countryCode,
                width: 20,
                height: 15,
                shape: const RoundedRectangle(3),
              ),
              const SizedBox(width: 10),
              Text(
                selectedCountry?.phoneCode ?? phoneCode,
                style: const TextStyle(
                  color: ColorRes.primary,
                  fontFamily: FontRes.bold,
                  fontSize: 14,
                ),
              ),
              const Icon(Icons.keyboard_arrow_down_rounded,
                  size: 18, color: ColorRes.primary),
            ],
          ),
        ),
      ),
    );
  }

  void fetchSelectedCountry() async {
    String response = await rootBundle.loadString(AssetRes.countryJson);
    Countries? countries = Countries.fromJson(jsonDecode(response));
    selectedCountry = countries.country?.firstWhere(
      (element) => element.phoneCode == widget.selectedCountry?.phoneCode,
      orElse: () => Country(),
    );
    setState(() {});
  }
}

class CountrySheet extends StatefulWidget {
  final Function(Country countri) onTap;

  const CountrySheet({Key? key, required this.onTap}) : super(key: key);

  @override
  State<CountrySheet> createState() => _CountrySheetState();
}

class _CountrySheetState extends State<CountrySheet> {
  List<Country> filterCountries = [];
  TextEditingController controller = TextEditingController();
  Countries? countries;
  CountryFlag? countryFlag;

  @override
  void initState() {
    super.initState();
    getCountryData();

    controller.addListener(_filterCountries);
  }

  void getCountryData() async {
    String response = await rootBundle.loadString(AssetRes.countryJson);
    countries = Countries.fromJson(jsonDecode(response));

    filterCountries = countries?.country ?? [];
    countryFlag = CountryFlag.fromCountryCode(countryCode);

    setState(() {});
  }

  void _filterCountries() {
    setState(() {
      filterCountries = (countries?.country ?? [])
          .where((country) => country.countryName!
              .toLowerCase()
              .contains(controller.text.trim().toLowerCase()))
          .toList();
    });
  }

  @override
  void dispose() {
    controller.removeListener(_filterCountries);
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SheetSafeArea(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: AppSheetHeader(
                title: S.of(context).selectCountry, onClose: () => Get.back()),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: S.current.searchCountryName,
                prefixIcon: const Icon(Icons.search_rounded, size: 22),
              ),
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemCount: filterCountries.length,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              separatorBuilder: (context, index) =>
                  const Divider(height: 1, indent: 52),
              itemBuilder: (context, index) {
                return InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () {
                    widget.onTap(filterCountries[index]);
                    Get.back();
                  },
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                    child: Row(
                      children: [
                        CountryFlag.fromCountryCode(
                          shape: const RoundedRectangle(4),
                          filterCountries[index].countryCode ?? countryCode,
                          width: 28,
                          height: 20,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            filterCountries[index].countryName ?? countryName,
                            style: const TextStyle(
                                color: ColorRes.textPrimary,
                                fontFamily: FontRes.semiBold,
                                fontSize: 14.5),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          filterCountries[index].phoneCode ?? phoneCode,
                          style: const TextStyle(
                            color: ColorRes.textMuted,
                            fontFamily: FontRes.semiBold,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
