import 'package:doctor_flutter/common/chat_widget/chat_date_formate.dart';
import 'package:doctor_flutter/common/chat_widget/chat_image_card.dart';
import 'package:doctor_flutter/common/chat_widget/chat_msg_text_card.dart';
import 'package:doctor_flutter/common/chat_widget/chat_video_card.dart';
import 'package:doctor_flutter/common/common_fun.dart';
import 'package:doctor_flutter/model/chat/chat.dart';
import 'package:doctor_flutter/model/doctorProfile/registration/registration.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/firebase_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MessageCenterArea extends StatelessWidget {
  final ScrollController scrollController;
  final List<ChatMessage> chatData;
  final DoctorData? doctorData;
  final Function(ChatMessage? chatMessage) onLongPress;
  final List<String> timeStamp;

  const MessageCenterArea(
      {Key? key,
      required this.scrollController,
      required this.chatData,
      required this.doctorData,
      required this.onLongPress,
      required this.timeStamp})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        controller: scrollController,
        itemCount: chatData.length,
        reverse: true,
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          ChatMessage? data = chatData[index];
          return _yourMsg(
              data,
              data.senderUser?.userIdentity ==
                  CommonFun.setDoctorId(doctorId: doctorData?.id));
        },
      ),
    );
  }

  _yourMsg(ChatMessage data, bool isMe) {
    bool selected = timeStamp.contains('${data.id}');
    return GestureDetector(
      onLongPress: () => onLongPress(data),
      onTap: () => timeStamp.isNotEmpty ? onLongPress(data) : () {},
      child: Container(
        foregroundDecoration: BoxDecoration(
            color: selected
                ? ColorRes.iceberg.withValues(alpha: 0.5)
                : ColorRes.transparent),
        padding: const EdgeInsets.only(left: 10, right: 10, bottom: 2),
        child: Column(
          crossAxisAlignment:
              isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            data.msgType == FirebaseRes.text
                ? ChatMsgTextCard(
                    msg: data.msg ?? '',
                    cardColor:
                        isMe ? ColorRes.havelockBlue : ColorRes.whiteSmoke,
                    textColor: isMe ? ColorRes.white : ColorRes.textPrimary)
                : data.msgType == FirebaseRes.image
                    ? ChatImageCard(
                        imageUrl: data.image,
                        time: data.id,
                        msg: data.msg,
                        imageCardColor:
                            isMe ? ColorRes.havelockBlue : ColorRes.whiteSmoke,
                        margin: EdgeInsets.only(
                            left: isMe ? Get.width / 2.3 : 0,
                            right: isMe ? 0 : Get.width / 2.3),
                        imageTextColor:
                            isMe ? ColorRes.white : ColorRes.textPrimary)
                    : ChatVideoCard(
                        imageUrl: data.image,
                        time: data.id,
                        msg: data.msg,
                        videoUrl: data.video,
                        margin: EdgeInsets.only(
                            left: isMe ? Get.width / 2.3 : 0,
                            right: isMe ? 0 : Get.width / 2.3),
                        imageCardColor:
                            isMe ? ColorRes.havelockBlue : ColorRes.whiteSmoke,
                        imageTextColor:
                            isMe ? ColorRes.white : ColorRes.textPrimary),
            ChatDateFormat(time: data.id ?? '')
          ],
        ),
      ),
    );
  }
}
