import 'package:doctor_flutter/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Bulle de message texte. Les messages envoyés (fond coloré) ont leur coin
/// « queue » du côté de l'expéditeur.
class ChatMsgTextCard extends StatelessWidget {
  final String msg;
  final Color cardColor;
  final Color textColor;

  const ChatMsgTextCard(
      {Key? key,
      required this.msg,
      required this.cardColor,
      required this.textColor})
      : super(key: key);

  bool get _mine =>
      cardColor == ColorRes.havelockBlue || cardColor == ColorRes.primary;

  @override
  Widget build(BuildContext context) {
    const r = Radius.circular(18);
    const tail = Radius.circular(6);
    return Container(
      constraints: BoxConstraints(maxWidth: Get.width / 1.3),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: _mine ? null : cardColor,
        gradient: _mine
            ? const LinearGradient(
                colors: [ColorRes.crystalBlue, ColorRes.tuftsBlue],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight)
            : null,
        borderRadius: BorderRadiusDirectional.only(
          topStart: r,
          topEnd: r,
          bottomStart: _mine ? r : tail,
          bottomEnd: _mine ? tail : r,
        ),
      ),
      child: Text(
        msg,
        style: TextStyle(color: textColor, fontSize: 14.5, height: 1.4),
      ),
    );
  }
}
