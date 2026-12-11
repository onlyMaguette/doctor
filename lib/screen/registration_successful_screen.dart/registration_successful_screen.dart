import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/custom_ui.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/doctorProfile/registration/registration.dart';
import 'package:doctor_flutter/model/global/global_setting.dart';
import 'package:doctor_flutter/service/pref_service.dart';
import 'package:doctor_flutter/utils/asset_res.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/app_theme.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class RegistrationSuccessfulScreen extends StatefulWidget {
  const RegistrationSuccessfulScreen({Key? key}) : super(key: key);

  @override
  State<RegistrationSuccessfulScreen> createState() =>
      _RegistrationSuccessfulScreenState();
}

class _RegistrationSuccessfulScreenState
    extends State<RegistrationSuccessfulScreen> {
  PrefService prefService = PrefService();
  DoctorData? data;
  GlobalSettingData? settings;

  @override
  void initState() {
    prefData();
    super.initState();
  }

  void prefData() async {
    await prefService.init();
    data = prefService.getRegistrationData();
    settings = prefService.getSettingData();
    setState(() {});
  }

  Widget _infoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppIconBadge(icon: icon, size: 36),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                text,
                style: const TextStyle(
                    color: ColorRes.textSecondary, fontSize: 14.5, height: 1.5),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.lightIcons,
      child: Scaffold(
        backgroundColor: ColorRes.background,
        body: InkWell(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () async {
            if (data?.status == 0) {
              CustomUi.snackBar(
                  message: S.current.yourProfileIsPending,
                  iconData: Icons.person);
            }
          },
          child: SingleChildScrollView(
            padding: EdgeInsets.only(
                bottom: MediaQuery.paddingOf(context).bottom + 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: StyleRes.headerGradient,
                    borderRadius:
                        BorderRadius.vertical(bottom: Radius.circular(36)),
                  ),
                  padding: EdgeInsets.fromLTRB(
                      24, MediaQuery.paddingOf(context).top + 36, 24, 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FadeSlideIn(
                        child: Container(
                          height: 84,
                          width: 84,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: ColorRes.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                  color: ColorRes.ink.withValues(alpha: 0.18),
                                  blurRadius: 24,
                                  offset: const Offset(0, 10))
                            ],
                          ),
                          child: Image.asset(AssetRes.iconParkSolidCorrect,
                              color: ColorRes.success),
                        ),
                      ),
                      const SizedBox(height: 22),
                      FadeSlideIn(
                        delayMs: 80,
                        child: RichText(
                          text: TextSpan(
                            text: S.current.doctor,
                            style: const TextStyle(
                                color: ColorRes.white,
                                fontSize: 26,
                                fontFamily: FontRes.extraBold),
                            children: [
                              TextSpan(
                                text: " ${S.current.registration}",
                                style: const TextStyle(
                                    color: ColorRes.white,
                                    fontFamily: FontRes.medium),
                              )
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      FadeSlideIn(
                        delayMs: 140,
                        child: Text(
                          S.current.submissionSuccessful,
                          style: TextStyle(
                              color: ColorRes.white.withValues(alpha: 0.92),
                              fontFamily: FontRes.semiBold,
                              fontSize: 17),
                        ),
                      ),
                      const SizedBox(height: 16),
                      FadeSlideIn(
                        delayMs: 200,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: ColorRes.white.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(
                                color: ColorRes.white.withValues(alpha: 0.3)),
                          ),
                          child: Text(
                            '${S.current.requestId}${data?.doctorNumber ?? ''}',
                            style: const TextStyle(
                                color: ColorRes.white,
                                fontFamily: FontRes.bold,
                                fontSize: 13.5),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                FadeSlideIn(
                  delayMs: 260,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.fromLTRB(16, 18, 16, 4),
                    decoration: SectionStyle.decoration,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _infoRow(Icons.fact_check_rounded,
                            S.current.allOfTheDetailsEtc),
                        _infoRow(Icons.schedule_rounded,
                            S.current.itWillTakeAroundEtc),
                        _infoRow(Icons.support_agent_rounded,
                            S.current.writeUsOnBelowEtc),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                if ((settings?.supportEmail ?? '').isNotEmpty)
                  FadeSlideIn(
                    delayMs: 320,
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: ColorRes.primarySoft,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.mail_outline_rounded,
                              color: ColorRes.primary),
                          const SizedBox(width: 10),
                          Expanded(
                            child: SelectableText(
                              settings?.supportEmail ?? '',
                              style: const TextStyle(
                                  color: ColorRes.primaryDark,
                                  fontSize: 15,
                                  fontFamily: FontRes.bold),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
