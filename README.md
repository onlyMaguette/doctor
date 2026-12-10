# doctor_flutter

# Date: 07 Oct 2024

## Summary

- update `pubspec.yaml` file
- Remove `intl_phone_number_input: ^0.7.4` Library
- Replace Library `mobile_scanner: ^5.1.1` To `qr_code_scanner_plus: ^2.0.6`
- Default `appLanguageCode` Variable add in [const_res.dart](lib/utils/const_res.dart)

#### Updated Files

- [pubspec.yaml](pubspec.yaml)
- accept_reject_screen.dart
- accept_reject_screen_controller.dart
- add_bank_detail_screen_controller.dart
- appointment_chat_screen_controller.dart
- appointment_screen.dart
- common_fun.dart
- const_res.dart
- doctor_profile_screen_one_controller.dart
- languages_screen_controller.dart
- main.dart
- message_chat_screen_controller.dart
- mobile_number_box.dart
- otp_sheet.dart
- otp_sheet_controller.dart
- personal_information_screen.dart
- personal_information_screen_controller.dart
- qr_scanner.dart
- select_category_screen_controller.dart
- service_location_screen_controller.dart
- splash_screen.dart
- starting_profile_screen.dart
- starting_profile_screen_controller.dart
- video_call_placeholder.dart
- video_call_screen.dart
- video_preview_screen_controller.dart

#### Added Files

None

#### Deleted Files

None


----------------------------------------------------------------------------------------------------
# Date: 18 July 2024

## Summary

- "Push Notification" String english to greek

#### Updated Files

- [intl_el.arb](lib/l10n/intl_el.arb)
- custom_animated_bottom_bar.dart

#### Added Files

None

#### Deleted Files

None


-----------------------------------------------------------------------------------

# Date: 16 July 2024

## Summary

- Show & Edit Doctor Category
- Country code issue fixed
- Remove [Qr_code_scanner](/pubspec.yaml) or
  Add [mobile_scanner: ^5.1.1](https://pub.dev/packages/mobile_scanner)

#### Updated Files

- [AppDelegate.swift](/ios/Runner/AppDelegate.swift)
- [Podfile](/ios/Podfile)
- [pubspec.yaml](/pubspec.yaml)
- accept_reject_screen.dart
- api_service.dart
- appointment_chat_screen_controller.dart
- appointment_detail_card.dart
- chart_box.dart
- const_res.dart
- custom_ui.dart
- doctor_profile_screen_one.dart
- doctor_profile_screen_one_controller.dart
- fetch_user_detail.dart
- intl_ar.arb
- intl_da.arb
- intl_de.arb
- intl_el.arb
- intl_en.arb
- intl_es.arb
- intl_fr.arb
- intl_hi.arb
- intl_id.arb
- intl_it.arb
- intl_ja.arb
- intl_ko.arb
- intl_nb.arb
- intl_nl.arb
- intl_pl.arb
- intl_pt.arb
- intl_ru.arb
- intl_th.arb
- intl_tr.arb
- intl_vi.arb
- intl_zh.arb
- login_screen_controller.dart
- main.dart
- mark_complete_sheet.dart
- messages_en.dart
- my_app.dart
- my_app_controller.dart
- personal_information_screen.dart
- personal_information_screen_controller.dart
- profile_detail_screen.dart
- profile_screen.dart
- registration_screen_controller.dart
- review_page.dart
- select_category_screen.dart
- select_category_screen_controller.dart
- service_location_screen.dart
- service_location_screen_controller.dart
- services_screen.dart
- services_screen_controller.dart
- splash_screen.dart
- splash_screen_controller.dart
- starting_profile_screen.dart
- starting_profile_screen_controller.dart
- video_call_placeholder.dart
- video_call_screen.dart

#### Added Files

None

#### Deleted Files

None


----------------------------------------------------------------------------------------------------

# Date: 10 May 2024

## Summary
- Gradle Migration

#### Updated Files
- build.gradle
- build.gradle
- gradle.properties
- gradle-wrapper.properties
- l10n.dart
- main.dart
- pubspec.lock
- pubspec.yaml
- settings.gradle

#### Added Files
- proguard-rules.pro

#### Deleted Files

None

----------------------------------------------------------------------------------------------------

# Date: 27 March 2024

## Summary
Chat Id Changes :-

- Example
  doctorId =1;
  patientId =1;


- Now
  patientId = 1P
  doctorId=1D

- Notification Bug Fixed
