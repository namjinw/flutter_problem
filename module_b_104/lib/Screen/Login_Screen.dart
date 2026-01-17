import 'dart:developer';

import 'package:flutter/material.dart' hide showDialog;
import 'package:flutter/services.dart';
import 'package:module_b_104/Screen/Controller/UserController.dart';
import 'package:module_b_104/Utils/Utils.dart';

import 'Wigets/Wigets.dart';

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
    passwordController.dispose();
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

  Widget Top() => Padding(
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

  Widget Bottom() => Padding(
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

  Widget LoginForm() => Column(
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

  Widget LoginSimbol() => Padding(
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

  Widget LoginInputs() => Column(
    children: [
      Form(
        key: emailkey,
        child: Column(
          children: [
            MyTextFiled(
              70,
              '이메일을 입력해주세요',
              emialContoroller,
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
              70,
              '비밀번호를 입력해주세요',
              passwordController,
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
        ),
      ),
    ],
  );

  Widget LoginButtons() => Column(
    children: [
      MyButton('로그인 하기', bg, Colors.white, () async {
        if (emailkey.currentState!.validate()) {
          final response = await LoginController.lopgin(
            emialContoroller.text,
            passwordController.text,
          );

          if (response != null && response.success) {
            log('$response');
            showDialog(context, response);
          } else {
            log('$response');
            showDialog(context, response);
          }
        }
      }),
      SizedBox(height: 10),
      MyButton('회원가입 하러가기', Colors.white, bg, () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('아직 준비중인 기능입니다!'),
            backgroundColor: Colors.black45,
            duration: Duration(seconds: 2),
          ),
        );
      }),
    ],
  );
}
