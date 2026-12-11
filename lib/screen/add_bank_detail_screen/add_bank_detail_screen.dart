import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:doctor_flutter/common/doctor_profile_text_filed.dart';
import 'package:doctor_flutter/common/doctor_reg_button.dart';
import 'package:doctor_flutter/common/top_bar_area.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/screen/add_bank_detail_screen/add_bank_detail_screen_controller.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/const_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddBankDetailScreen extends StatelessWidget {
  const AddBankDetailScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AddBankDetailScreenController());
    return Scaffold(
      backgroundColor: ColorRes.white,
      body: Column(
        children: [
          TopBarArea(title: S.current.addBankDetails),
          Expanded(
            child: SingleChildScrollView(
              child: GetBuilder(
                  init: controller,
                  builder: (context) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DoctorProfileTextField(
                          isExample: false,
                          title: S.current.bankName,
                          exampleTitle: "",
                          errorColor: controller.isBankName
                              ? ColorRes.bittersweet.withValues(alpha: 0.2)
                              : ColorRes.whiteSmoke,
                          hintTextColor: controller.isBankName == true
                              ? ColorRes.bittersweet
                              : ColorRes.silverChalice,
                          hintTitle: controller.isBankName == true
                              ? S.current.enterBankName
                              : S.current.enterHere,
                          controller: controller.bankNameController,
                        ),
                        DoctorProfileTextField(
                          isExample: false,
                          title: S.current.accountNumber,
                          exampleTitle: "",
                          controller: controller.accountNumberController,
                          errorColor: controller.isAccountNumber == true
                              ? ColorRes.bittersweet.withValues(alpha: 0.2)
                              : ColorRes.whiteSmoke,
                          hintTextColor: controller.isAccountNumber == true
                              ? ColorRes.bittersweet
                              : ColorRes.silverChalice,
                          hintTitle: controller.isAccountNumber == true
                              ? S.current.enterAccountName
                              : S.current.enterHere,
                        ),
                        DoctorProfileTextField(
                          isExample: false,
                          title: S.current.reEnterAccountNumber,
                          exampleTitle: "",
                          errorColor: controller.isReAccountNumber == true
                              ? ColorRes.bittersweet.withValues(alpha: 0.2)
                              : ColorRes.whiteSmoke,
                          hintTextColor: controller.isReAccountNumber == true
                              ? ColorRes.bittersweet
                              : ColorRes.silverChalice,
                          hintTitle: controller.isReAccountNumber == true
                              ? S.current.enterReAccountNumber
                              : S.current.enterHere,
                          controller: controller.reAccountNumberController,
                        ),
                        DoctorProfileTextField(
                          isExample: false,
                          title: S.current.holdersName,
                          exampleTitle: "",
                          errorColor: controller.isHolderName == true
                              ? ColorRes.bittersweet.withValues(alpha: 0.2)
                              : ColorRes.whiteSmoke,
                          hintTextColor: controller.isHolderName == true
                              ? ColorRes.bittersweet
                              : ColorRes.silverChalice,
                          hintTitle: controller.isHolderName == true
                              ? S.current.enterHolderName
                              : S.current.enterHere,
                          controller: controller.holderNameController,
                        ),
                        DoctorProfileTextField(
                          isExample: false,
                          title: S.current.swiftCode,
                          exampleTitle: "",
                          errorColor: controller.isSwiftCode == true
                              ? ColorRes.bittersweet.withValues(alpha: 0.2)
                              : ColorRes.whiteSmoke,
                          hintTextColor: controller.isSwiftCode == true
                              ? ColorRes.bittersweet
                              : ColorRes.silverChalice,
                          hintTitle: controller.isSwiftCode == true
                              ? S.current.swiftCode
                              : S.current.enterHere,
                          controller: controller.swiftCodeController,
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(22, 18, 20, 8),
                          child: Text(
                            S.current.cancelledChequePhoto,
                            style: const TextStyle(
                              fontFamily: FontRes.semiBold,
                              color: ColorRes.textPrimary,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        Container(
                          height: 120,
                          width: 120,
                          margin: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                          child: InkWell(
                            onTap: controller.onChequePhotoTap,
                            borderRadius: BorderRadius.circular(18),
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(color: ColorRes.primary.withValues(alpha: 0.35), width: 1.5),
                              ),
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(17),
                                    child: controller.chequePhoto != null
                                        ? Image.file(
                                            File(controller.chequePhoto!.path),
                                            errorBuilder:
                                                (context, error, stackTrace) {
                                              return Container(
                                                color: ColorRes.whiteSmoke,
                                              );
                                            },
                                            height: 120,
                                            width: 120,
                                            fit: BoxFit.cover,
                                          )
                                        : controller.networkChequeImage != null
                                            ? CachedNetworkImage(
                                                imageUrl:
                                                    '${ConstRes.itemBaseURL}${controller.networkChequeImage}',
                                                height: 120,
                                                width: 120,
                                                fit: BoxFit.cover,
                                                errorWidget: (context, error,
                                                    stackTrace) {
                                                  return Container(
                                                      color:
                                                          ColorRes.whiteSmoke);
                                                },
                                              )
                                            : Container(
                                                height: 120,
                                                width: 120,
                                                color: ColorRes.primarySoft.withValues(alpha: 0.5),
                                              ),
                                  ),
                                  Container(
                                    height: 40,
                                    width: 40,
                                    decoration: BoxDecoration(
                                      color: ColorRes.white,
                                      shape: BoxShape.circle,
                                      boxShadow: StyleRes.cardShadow,
                                    ),
                                    child: const Icon(Icons.add_a_photo_rounded, color: ColorRes.primary, size: 20),
                                  )
                                ],
                              ),
                            ),
                          ),
                        )
                      ],
                    );
                  }),
            ),
          ),
          DoctorRegButton(
              onTap: controller.manageDrBankAccountApiCall,
              title: S.current.add)
        ],
      ),
    );
  }
}
