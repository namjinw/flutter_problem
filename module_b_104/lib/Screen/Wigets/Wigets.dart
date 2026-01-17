import 'package:flutter/material.dart';
import 'package:module_b_104/Screen/Model/ChatModel.dart';
import 'package:module_b_104/Utils/Utils.dart';

import '../Controller/UserController.dart';
import '../Home_Screen.dart';
import '../Model/UserModel.dart';

Widget MyButton(
    String text,
    Color textcolor,
    Color boxcolor,
    VoidCallback? onTap,
    ) => GestureDetector(
  onTap: onTap,
  child: Container(
    width: double.infinity,
    height: 58,
    decoration: BoxDecoration(
      color: boxcolor,
      borderRadius: BorderRadius.all(Radius.circular(10)),
      border: Border.all(width: 2, color: bg),
    ),
    child: Center(
      child: Text(
        text,
        style: TextStyle(
          color: textcolor,
          fontFamily: Lex,
          fontSize: 14,
          fontWeight: FontWeight.w900,
          decoration: TextDecoration.none,
        ),
      ),
    ),
  ),
);

Widget MyTextFiled(
    double height,
    String labelTexts,
    TextEditingController controller,
    TextInputType textInputType,
    String? Function(String?)? validator, {
      bool obstext = false,
    }) => Focus(
  child: Builder(
    builder: (context) {
      final isFocused = Focus.of(context).hasFocus;

      return Container(
        width: double.infinity,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            isFocused
                ? BoxShadow(
              color: bg.withOpacity(0.2),
              blurRadius: 8,
              offset: Offset(0, 4),
            )
                : BoxShadow(color: Colors.transparent),
          ],
          border: Border.all(width: 2, color: isFocused ? bg : Colors.grey),
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Center(
            child: Material(
              color: Colors.transparent,
              child: TextFormField(
                style: TextStyle(
                  fontFamily: Lex,
                  fontWeight: FontWeight.w700,
                ),
                controller: controller,
                maxLines: 1,
                cursorColor: Colors.black,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                decoration: InputDecoration(
                  labelText: labelTexts,
                  labelStyle: TextStyle(
                    color: Color(0xFF8A8A8A),
                    fontFamily: Lex,
                    fontWeight: FontWeight.w700,
                  ),
                  border: InputBorder.none,
                ),
                keyboardType: textInputType,
                obscureText: obstext,
                validator: validator,
              ),
            ),
          ),
        ),
      );
    },
  ),
);

void showDialog(BuildContext context, LoginResponse? response) {
  showGeneralDialog(
    context: context,
    barrierLabel: '로그인',
    barrierDismissible: false,
    pageBuilder: (context, animation1, animation2) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Container(
            width: double.infinity,
            height: 250,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: bg, width: 3),
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    'assets/simbol_white.png',
                    width: 55,
                    fit: BoxFit.cover,
                    color: Colors.black,
                    colorBlendMode: BlendMode.srcIn,
                  ),
                  Text(
                    response?.message ?? "이메일 또는 비밀번호가 다릅니다",
                    style: TextStyle(
                      color: Colors.black,
                      fontFamily: Lex,
                      fontWeight: FontWeight.w900,
                      fontSize: 18,
                      decoration: TextDecoration.none,
                    ),
                  ),
                  MyButton('확인', bg, Colors.white, () async {
                    if (response?.success == true) {
                      UserModel? userInfo = await LoginController.usersme(response?.token);
                      print('userInfo: ${userInfo}');
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (_) => HomeScreen(usrInfo: userInfo, token: response?.token,)),
                            (route) => false,
                      );
                    } else {
                      Navigator.pop(context);
                    }
                  }),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}

void Make_room_Dialog(BuildContext context, ChatRoomResponse? response) {
  showGeneralDialog(
    context: context,
    barrierLabel: '채팅방 생성',
    barrierDismissible: false,
    pageBuilder: (context, animation1, animation2) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Container(
            width: double.infinity,
            height: 250,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: bg, width: 3),
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    'assets/simbol_white.png',
                    width: 55,
                    fit: BoxFit.cover,
                    color: Colors.black,
                    colorBlendMode: BlendMode.srcIn,
                  ),
                  Text(
                    response?.message ?? "채팅방 생성 실패에 실패하였습니다.",
                    style: TextStyle(
                      color: Colors.black,
                      fontFamily: Lex,
                      fontWeight: FontWeight.w900,
                      fontSize: 18,
                      decoration: TextDecoration.none,
                    ),
                  ),
                  MyButton('확인', bg, Colors.white, () {
                    Navigator.pop(context);
                  }),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}