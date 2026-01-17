import 'dart:ffi';
import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:module_b_104/Screen/Animation/Animation.dart';
import 'package:module_b_104/Screen/Login_Screen.dart';
import 'package:module_b_104/Utils/Utils.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

// with TickerProviderStateMixin: 프레임 마다 애니메이션을 업데이트 해야 하는데 이를 위해서 신호를 주는 Tick 사용

class _LoadingScreenState extends State<LoadingScreen>
    with TickerProviderStateMixin {
  // AnimationController: 애니메이션 시간 진행 관리
  late SetLogoAnimation logoAnim;
  late button_End button_end;

  @override
  void initState() {
    super.initState();

    logoAnim = SetLogoAnimation(vsync: this);
    button_end = button_End(vsync: this);

    logoAnim.controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        button_end.start();
      }
    });

    _startLogoAnimation();
  }

  void _startLogoAnimation() async {
    await Future.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    logoAnim.start();
  }

  @override
  void dispose() {
    logoAnim.dispose();
    super.dispose();
  }

  double nextButtonBottom = 5;
  Duration ButtonAnimation = Duration.zero;

  bool isDragged = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          mainAxisSize: MainAxisSize.max,

          children: [
            LogoObject(),

            SizedBox(height: 100),

            LoadingButton(),

            SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget LogoObject() => Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,

        children: [
          AnimatedBuilder(
            animation: logoAnim.controller,
            builder: (context, child) {
              return Opacity(
                opacity: logoAnim.opacity.value,
                child: Transform.rotate(
                  angle: logoAnim.rotaton.value,
                  child: Image.asset(
                    'assets/simbol_white.png',
                    width: logoAnim.size.value,
                    fit: BoxFit.contain,
                  ),
                ),
              );
            },
          ),

          SizedBox(width: 18),

          AnimatedBuilder(
            animation: logoAnim.controller,
            builder: (context, _) {
              return SizedBox(
                width: 208,
                child: ClipRect(
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: logoAnim.textbox_width.value,
                    child: Text(
                      "Connex Chat",
                      maxLines: 1,
                      softWrap: false,
                      overflow: TextOverflow.clip,
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: 'LexendDeca',
                        fontSize: 32,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),

      SizedBox(height: 15),

      AnimatedBuilder(
        animation: logoAnim.controller,
        builder: (context, _) {
          return Opacity(
            opacity: logoAnim.bottom_text_opacity.value,
            child: Transform.translate(
              offset: Offset(0, logoAnim.bottom_text_y.value),
              child: Center(
                child:
                Text(
                  '언제 어디서든 안정적인 근무를 위해',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontFamily: 'LexendDeca',
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ),
          );
        },
      ),

    ],
  );

  Widget LoadingButton() => SizedBox(
    height: 150,
    width: 70,
    child: Stack(
      alignment: Alignment.bottomCenter,
      children: [
        AnimatedBuilder(
          animation: logoAnim.controller,
          builder: (context, _) {
            return Opacity(
              opacity: logoAnim.dragbar_opacity.value,
              child: Container(
                height: 160,
                width: 70,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.white.withOpacity(0.6),
                      Colors.white.withOpacity(0.0),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
        Container(
          height: 160,
          width: 70,
          child: Center(
            child: AnimatedBuilder(
              animation: logoAnim.controller,
              builder: (context, _) {
                return Opacity(
                  opacity: logoAnim.icon_opacity.value,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 1,
                    children: [
                      if (!isDragged)
                        Transform.translate(
                          offset: Offset(0, 20),
                          child: Icon(
                            Icons.keyboard_arrow_up_outlined,
                            size: 30,
                            color: Colors.white.withOpacity(0.5),
                          ),
                        ),
                      if (!isDragged)
                        Icon(
                          Icons.keyboard_arrow_up_outlined,
                          size: 30,
                          color: Colors.white,
                        ),
                      SizedBox(height: 50),
                    ],
                  ),
                );
              },
            ),
          ),
        ),

        AnimatedBuilder(
          animation: Listenable.merge([
            logoAnim.controller,
            button_end.controller
          ]),
          builder: (context, _) {
            return Stack(
              alignment: Alignment.bottomCenter,
              children: [
                AnimatedPositioned(
                  duration: ButtonAnimation,
                  curve: Curves.easeOutBack,
                  bottom: nextButtonBottom,
                  child: Transform.translate(
                    offset: Offset(
                      0,
                      isDragged ? 0 : button_end.offset_y.value
                    ),
                    child: GestureDetector(
                      onVerticalDragUpdate: (details) {
                        // details: 제스쳐 이벤트 발생시 자동으로 전달하는 매개변수임
                        setState(() {
                          // delta: 프레임동안 이돋한 거리, dy: y축으로 이동
                          nextButtonBottom -= details.delta.dy;
                          ButtonAnimation = Duration.zero;
                    
                          isDragged = true;
                          button_end.controller.stop();
                    
                          if (nextButtonBottom < 5) nextButtonBottom = 5;
                          if (nextButtonBottom > 80) nextButtonBottom = 80;
                        });
                      },
                      onVerticalDragEnd: (detales) {
                        ButtonAnimation = const Duration(milliseconds: 300);
                        isDragged = false;
                    
                        if (nextButtonBottom >= 70) {
                          Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(builder: (_) => LoginScreen() ),
                              (route) => false
                          );
                        } else {
                          setState(() {
                            nextButtonBottom = 5;
                          });

                          Future.delayed(const Duration(milliseconds: 300), () {
                            if (mounted) {
                              button_end.start();
                            }
                          });
                        }
                      },
                      child: Opacity(
                        opacity: logoAnim.button_opacity.value,
                        child: Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Center(
                            child: Text(
                              "NEXT",
                              style: TextStyle(
                                fontSize: 14,
                                color: bg,
                                fontFamily: 'LexendDeca',
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ]
            );
          },
        ),
      ],
    ),

  );
}