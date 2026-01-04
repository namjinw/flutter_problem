import 'dart:math';
import 'package:flutter/animation.dart';

class SetLogoAnimation {

  late final AnimationController controller;
  late final Animation<double> rotaton;
  late final Animation<double> opacity;
  late final Animation<double> size;
  late final Animation<double> textbox_width;
  late final Animation<double> simboltext_opacity;
  late final Animation<double> simboltext_bottom;
  late final Animation<double> bottom_text_opacity;
  late final Animation<double> bottom_text_y;
  late final Animation<double> button_opacity;
  late final Animation<double> icon_opacity;
  late final Animation<double> dragbar_opacity;
  late final Animation<double> dragbar_height;

  SetLogoAnimation({
    required TickerProvider vsync,
  }) {
    controller = AnimationController(
      vsync: vsync, // 현재 화면 객체, 프레임 신호 제공
      duration: const Duration(milliseconds: 3700), // 애니메이션이 완료되는 총 시간
    );

    // CurvedAnimation: 애니메이션 속도 곡선 <= 이걸 쓰면 일정한 속도로 움직이는
    // AnimationController과 다르게 급/감속 가능

    rotaton = Tween<double>(begin: pi / 2, end: 0.0).animate(
      CurvedAnimation(
        parent: controller, // parent → 애니메이션 진행률을 제공할 AnimationController
        curve: Interval(0.0, 0.15, curve: Curves.easeOutBack),
      ),
    );

    size = Tween<double>(
      begin: 0.0,
      end: 50.0,
    ).animate(
        CurvedAnimation(parent: controller, curve: Interval(0.0, 0.15, curve: Curves.easeOutBack))
    );

    opacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: controller, curve: Interval(0.0, 0.05, curve: Curves.easeIn)),
    );

    textbox_width = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: controller, curve: Interval(0.2, 0.4, curve: Curves.easeInOut))
    );

    bottom_text_y = Tween<double>(begin: 20, end: 0.0).animate(
      CurvedAnimation(parent: controller, curve: Interval(0.4, 0.55, curve: Curves.easeOut))
    );

    bottom_text_opacity = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: controller, curve: Interval(0.4, 0.55, curve: Curves.easeIn))
    );

    button_opacity = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: controller, curve: Interval(0.6, 0.75, curve: Curves.easeIn))
    );

    icon_opacity = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: controller, curve: Interval(0.8, 0.9, curve: Curves.easeIn))
    );

    dragbar_opacity = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: controller, curve: Interval(0.8, 0.9, curve: Curves.easeIn))
    );
  }

  void start() => controller.forward();

  void dispose() => controller.dispose();
}

class button_End {
  final AnimationController controller;
  late Animation<double> offset_y;

  button_End({required TickerProvider vsync})
    :  controller = AnimationController(
        vsync: vsync,
        duration: const Duration(seconds: 1)
    ) {
      offset_y = Tween<double>(begin: 0, end: -
      5).animate(
          CurvedAnimation(parent: controller, curve: Interval(0.6, 1, curve: Curves.easeOut))
      );
  }

  void start() => controller.repeat(reverse: true);
  void stop() => controller.stop();
  void dispose() => controller.dispose();
}