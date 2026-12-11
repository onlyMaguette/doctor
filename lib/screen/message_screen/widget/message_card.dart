import 'package:doctor_flutter/common/brand.dart';
import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/common_fun.dart';
import 'package:doctor_flutter/common/custom_ui.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/chat/chat.dart';
import 'package:doctor_flutter/screen/message_chat_screen/message_chat_screen.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MessageCard extends StatelessWidget {
  final List<Conversation?> userList;
  final Function(Conversation? user) onLongPress;

  const MessageCard(
      {Key? key, required this.userList, required this.onLongPress})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: userList.isEmpty
          ? CustomUi.noDataImage(
              message: S.current.noUser, icon: Icons.forum_rounded)
          : ListView.separated(
              itemCount: userList.length,
              padding: const EdgeInsets.only(top: 4, bottom: 24),
              separatorBuilder: (context, index) =>
                  const Divider(indent: 92, endIndent: 20, height: 1),
              itemBuilder: (context, index) {
                Conversation? user = userList[index];
                final unread = (user?.user?.msgCount ?? 0) != 0;
                return FadeSlideIn(
                  delayMs: index.clamp(0, 8) * 40,
                  child: InkWell(
                    onTap: () {
                      Get.to(() => const MessageChatScreen(), arguments: user);
                    },
                    onLongPress: () => onLongPress(user),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 12),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: unread ? StyleRes.linearGradient : null,
                            ),
                            child: Container(
                              padding: const EdgeInsets.all(2),
                              decoration: const BoxDecoration(
                                  color: ColorRes.white,
                                  shape: BoxShape.circle),
                              child: AppAvatar(
                                  name: user?.user?.username,
                                  image: user?.user?.image,
                                  size: 52,
                                  radius: 26),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  user?.user?.username ?? S.current.unKnown,
                                  maxLines: 1,
                                  style: const TextStyle(
                                      color: ColorRes.ink,
                                      fontFamily: FontRes.bold,
                                      fontSize: 15.5,
                                      overflow: TextOverflow.ellipsis),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  user?.lastMsg ?? '',
                                  maxLines: 1,
                                  style: TextStyle(
                                      color: unread
                                          ? ColorRes.textPrimary
                                          : ColorRes.textSecondary,
                                      fontFamily: unread
                                          ? FontRes.semiBold
                                          : FontRes.regular,
                                      fontSize: 13.5,
                                      overflow: TextOverflow.ellipsis),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                CommonFun.timeAgo(
                                  DateTime.fromMillisecondsSinceEpoch(
                                    int.parse(user?.time ?? ''),
                                  ),
                                ),
                                style: TextStyle(
                                    fontFamily:
                                        unread ? FontRes.bold : FontRes.medium,
                                    fontSize: 11.5,
                                    color: unread
                                        ? ColorRes.primary
                                        : ColorRes.textMuted),
                              ),
                              const SizedBox(height: 6),
                              !unread
                                  ? const SizedBox(height: 22, width: 22)
                                  : Container(
                                      constraints:
                                          const BoxConstraints(minWidth: 22),
                                      height: 22,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 6),
                                      decoration: BoxDecoration(
                                          gradient: StyleRes.linearGradient,
                                          borderRadius:
                                              BorderRadius.circular(11)),
                                      alignment: Alignment.center,
                                      child: Text(
                                        user?.user?.msgCount.toString() ?? '',
                                        style: const TextStyle(
                                            fontFamily: FontRes.bold,
                                            fontSize: 11.5,
                                            color: ColorRes.white),
                                      ),
                                    )
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
