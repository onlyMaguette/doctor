import 'package:doctor_flutter/common/brand.dart';
import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/chat/chat.dart';
import 'package:doctor_flutter/screen/message_chat_screen/message_chat_screen_controller.dart';
import 'package:doctor_flutter/screen/message_chat_screen/widget/bottom_selected_item_bar.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class MessageChatTopBar extends StatelessWidget {
  final Conversation conversation;
  final MessageChatScreenController controller;

  const MessageChatTopBar(
      {Key? key, required this.conversation, required this.controller})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    ChatUser? user = conversation.user;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.darkIcons,
      child: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          color: ColorRes.white,
          border: Border(bottom: BorderSide(color: ColorRes.border)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: SafeArea(
          bottom: false,
          child: Stack(
            children: [
              AnimatedOpacity(
                opacity: controller.timeStamp.isEmpty ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 300),
                child: Row(
                  children: [
                    AppCircleButton(
                      icon: rtl
                          ? Icons.arrow_forward_ios_rounded
                          : Icons.arrow_back_ios_new_rounded,
                      iconSize: 18,
                      onTap: () {
                        Get.back();
                      },
                    ),
                    const SizedBox(width: 12),
                    AppAvatar(
                        name: user?.username,
                        image: user?.image,
                        size: 46,
                        radius: 15),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user?.username ?? S.current.unKnown,
                            style: const TextStyle(
                              fontFamily: FontRes.bold,
                              color: ColorRes.ink,
                              fontSize: 16,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            ((user?.age ?? '0') == '0')
                                ? user?.gender == 'Male'
                                    ? S.current.male
                                    : S.current.feMale
                                : "${user?.age} ${S.current.years} · ${user?.gender == 'Male' ? S.current.male : S.current.feMale}",
                            style: const TextStyle(
                              fontFamily: FontRes.medium,
                              color: ColorRes.textSecondary,
                              fontSize: 12.5,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Positioned.fill(
                child: AnimatedOpacity(
                  opacity: controller.timeStamp.isNotEmpty ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 300),
                  child: Visibility(
                    visible: controller.timeStamp.isNotEmpty,
                    child: ColoredBox(
                      color: ColorRes.white,
                      child: BottomSelectedItemBar(
                        onBackTap: controller.onMsgDeleteBackTap,
                        selectedItemCount: controller.timeStamp.length,
                        onItemDelete: () {
                          Get.dialog(
                            ConfirmationDialog(
                              onPositiveBtn: controller.onChatItemDelete,
                              title: controller.timeStamp.length == 1
                                  ? '${S.current.deleteMessage}?'
                                  : '${S.current.delete} ${controller.timeStamp.length} ${S.current.messages}?',
                              positiveText: S.current.deleteForMe,
                              positiveTextColor: ColorRes.danger,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ConfirmationDialog extends StatelessWidget {
  final VoidCallback onPositiveBtn;
  final String title;
  final String positiveText;
  final Color positiveTextColor;
  final double aspectRatio;
  final String? title2;

  const ConfirmationDialog({
    Key? key,
    required this.onPositiveBtn,
    required this.title,
    required this.positiveText,
    this.aspectRatio = 1 / 0.5,
    this.positiveTextColor = ColorRes.havelockBlue,
    this.title2,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool destructive = positiveTextColor == ColorRes.danger ||
        positiveTextColor == ColorRes.lightRed ||
        positiveTextColor == ColorRes.bittersweet ||
        positiveTextColor == ColorRes.ferrariRed;
    final Color accent = destructive ? ColorRes.danger : ColorRes.primary;
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 26, 24, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.1), shape: BoxShape.circle),
              child: Icon(
                destructive
                    ? Icons.delete_outline_rounded
                    : Icons.help_outline_rounded,
                color: accent,
                size: 28,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: ColorRes.ink,
                  fontSize: 17,
                  height: 1.35,
                  fontFamily: FontRes.bold),
            ),
            if ((title2 ?? '').isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                title2!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    color: ColorRes.textSecondary,
                    fontSize: 13.5,
                    height: 1.45),
              ),
            ],
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 50,
                    child: OutlinedButton(
                      onPressed: () {
                        Get.back();
                      },
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 50),
                        foregroundColor: ColorRes.textSecondary,
                      ),
                      child: Text(
                        S.current.cancel,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontSize: 14.5, fontFamily: FontRes.semiBold),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SizedBox(
                    height: 50,
                    child: FilledButton(
                      onPressed: onPositiveBtn,
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 50),
                        backgroundColor:
                            destructive ? ColorRes.danger : positiveTextColor,
                      ),
                      child: Text(
                        positiveText,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontSize: 14.5, fontFamily: FontRes.semiBold),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
