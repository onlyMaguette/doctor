import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';

class ChatBottomTextFiled extends StatelessWidget {
  final TextEditingController msgController;
  final VoidCallback onSendTap;
  final VoidCallback onTextFiledTap;
  final FocusNode msgFocusNode;

  const ChatBottomTextFiled(
      {Key? key,
      required this.msgController,
      required this.onSendTap,
      required this.onTextFiledTap,
      required this.msgFocusNode})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Barre de saisie fixée en bas : gère la zone de sécurité basse (Home
    // Indicator / barre de navigation) et se cale au-dessus du clavier.
    // L'emplacement réservé à droite accueille le bouton de pièces jointes.
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: ColorRes.white,
        border: Border(top: BorderSide(color: ColorRes.border)),
      ),
      padding: const EdgeInsetsDirectional.only(
          start: 14, end: 6, top: 10, bottom: 10),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: Container(
                constraints: const BoxConstraints(minHeight: 44),
                alignment: Alignment.center,
                padding: const EdgeInsetsDirectional.only(start: 4, end: 3),
                decoration: BoxDecoration(
                    color: ColorRes.whiteSmoke,
                    borderRadius: BorderRadius.circular(24)),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: msgController,
                        onTap: onTextFiledTap,
                        focusNode: msgFocusNode,
                        minLines: 1,
                        maxLines: 4,
                        decoration: const InputDecoration(
                          filled: false,
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 12, vertical: 11),
                          isDense: true,
                        ),
                        style: const TextStyle(
                            fontSize: 14.5,
                            fontFamily: FontRes.regular,
                            color: ColorRes.textPrimary),
                        cursorColor: ColorRes.primary,
                        textCapitalization: TextCapitalization.sentences,
                      ),
                    ),
                    Material(
                      color: Colors.transparent,
                      shape: const CircleBorder(),
                      clipBehavior: Clip.antiAlias,
                      child: Ink(
                        decoration: const BoxDecoration(
                            gradient: StyleRes.linearGradient,
                            shape: BoxShape.circle),
                        child: InkWell(
                          onTap: onSendTap,
                          child: const SizedBox(
                            height: 38,
                            width: 38,
                            child: Icon(Icons.send_rounded,
                                color: ColorRes.white, size: 18),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),
            const SizedBox(height: 38, width: 38)
          ],
        ),
      ),
    );
  }
}
