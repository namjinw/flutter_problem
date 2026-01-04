import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:module_b_104/Screen/Controller/UserController.dart';
import 'package:module_b_104/Screen/Home_Screen.dart';
import 'package:module_b_104/Utils/Utils.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emialContoroller = TextEditingController();
  final emailkey = GlobalKey<FormState>();

  final TextEditingController passwordController = TextEditingController();
  final password = GlobalKey<FormState>();

  @override
  void dispose() {
    emialContoroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: bg,
        body: Column(
          children: [
            Expanded(flex: 3, child: Logo()),
            Expanded(flex: 8, child: LoginForm()),
          ],
        ),
      ),
    );
  }

  Widget Logo() => Column(children: [Top(), Bottom()]);

  Widget Top() =>
      Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset("assets/simbol_white.png", width: 35),
            SizedBox(width: 10),
            Text(
              "Connex Chat",
              style: TextStyle(
                color: Colors.white,
                fontFamily: Lex,
                fontWeight: FontWeight.w600,
                fontSize: 22,
              ),
            ),
          ],
        ),
      );

  Widget Bottom() =>
      Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "안녕하세요!",
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: Lex,
                    fontWeight: FontWeight.w700,
                    fontSize: 36,
                  ),
                ),
                Text(
                  "Connex chat과 함께 오늘도 활기찬 하루되세요",
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: Lex,
                    fontWeight: FontWeight.w400,
                    fontSize: 17,
                  ),
                ),
              ],
            ),
          ],
        ),
      );

  Widget LoginForm() =>
      Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(50),
                  topRight: Radius.circular(50),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 25, vertical: 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LoginSimbol(),
                    SizedBox(height: 20),
                    LoginInputs(),
                    SizedBox(height: 150),
                    LoginButtons(),
                  ],
                ),
              ),
            ),
          ),
        ],
      );

  Widget LoginSimbol() =>
      Padding(
        padding: EdgeInsets.only(left: 15),
        child: Text(
          "Login",
          style: TextStyle(
            color: bg,
            fontFamily: Lex,
            fontWeight: FontWeight.w700,
            fontSize: 26,
          ),
        ),
      );

  Widget MyTextFiled(String labelTexts,
      TextEditingController controller,
      GlobalKey<FormState> key,
      TextInputType textInputType,
      String? Function(String?)? validator, {
        bool obstext = false,
      }) =>
      Focus(
        child: Builder(
          builder: (context) {
            final isFocused = Focus
                .of(context)
                .hasFocus;

            return Container(
              width: double.infinity,
              height: 70,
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
                border: Border.all(
                    width: 2, color: isFocused ? bg : Colors.grey),
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Center(
                  child: Form(
                    key: key,
                    child: TextFormField(
                      style: TextStyle(
                        fontFamily: Lex,
                        fontWeight: FontWeight.w700,
                      ),
                      controller: controller,
                      maxLines: 1,
                      cursorColor: Colors.black,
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

  Widget LoginInputs() =>
      Column(
        children: [
          MyTextFiled(
            '이메일을 입력해주세요',
            emialContoroller,
            emailkey,
            TextInputType.emailAddress,
                (value) {
              if (value == null || value.isEmpty) {
                return '이메일을 공백으로 두면 안됩니다.';
              } else if (!value.contains("@")) {
                return '이메일은 \'@\'을 포함해야 합니다.';
              }
              return null;
            },
          ),
          SizedBox(height: 10),
          MyTextFiled(
            '비밀번호를 입력해주세요',
            passwordController,
            password,
            TextInputType.visiblePassword,
                (value) {
              if (value == null || value.isEmpty || value.length < 4) {
                return '비밀번호는 최소한 4자이상이여야 합니다.';
              }
              return null;
            },
            obstext: true,
          ),
        ],
      );

  Widget MyButton(String text,
      Color textcolor,
      Color boxcolor,
      VoidCallback? onTap,) =>
      GestureDetector(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          height: 55,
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
              ),
            ),
          ),
        ),
      );

  Widget LoginButtons() =>
      Column(
        children: [
          MyButton('로그인 하기', bg, Colors.white, () async {
            if (emailkey.currentState!.validate() &&
                password.currentState!.validate()) {
              final response = await LoginController.lopgin(
                emialContoroller.text,
                passwordController.text,
              );

              if (response != null && response.success) {
                log('$response');
                Navigator.pushAndRemoveUntil(
                    context, MaterialPageRoute(builder: (_) => HomeScreen()), (
                    route) => false
                );
              } else {
                log('$response');
                print('로그인 실패');
              }
            }
          }),
          SizedBox(height: 10),
          MyButton('회원가입 하러가기', Colors.white, bg, () {}),
        ],
      );
}
