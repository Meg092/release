import 'package:emotional_release/main.dart';
import 'package:emotional_release/pages/emotional_first/emotional_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:styled_widget/styled_widget.dart';
import 'bottle_painter.dart';
import 'emotional_first_logic.dart';

class EmotionalFirstPage extends GetView<EmotionalFirstLogic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: <Widget>[
          SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: SafeArea(
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: <Widget>[
                  const Text(
                    'Emotional release',
                    style: TextStyle(fontSize: 38, fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  <Widget>[
                    Expanded(
                        child: <Widget>[
                          Obx(() {
                            return Container(
                              width: 34,
                              height: 34,
                              decoration: BoxDecoration(
                                  color: controller.style.value == 0
                                      ? primaryColor
                                      : primaryColor.withAlpha(100),
                                  borderRadius: BorderRadius.circular(17)),
                              alignment: Alignment.center,
                              child: const Text(
                                '1',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w900),
                              ),
                            );
                          }),
                          const SizedBox(
                            height: 10,
                          ),
                          Obx(() {
                            return Text(
                              'Choosing emotions',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w900,
                                  color: controller.style.value == 0
                                      ? primaryColor
                                      : primaryColor.withAlpha(100)),
                            );
                          })
                        ].toColumn(mainAxisSize: MainAxisSize.min)),
                    const SizedBox(
                      width: 10,
                    ),
                    Expanded(
                        child: <Widget>[
                          Obx(() {
                            return Container(
                              width: 34,
                              height: 34,
                              decoration: BoxDecoration(
                                  color: controller.style.value == 1
                                      ? primaryColor
                                      : primaryColor.withAlpha(100),
                                  borderRadius: BorderRadius.circular(17)),
                              alignment: Alignment.center,
                              child: const Text(
                                '2',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w900),
                              ),
                            );
                          }),
                          const SizedBox(
                            height: 10,
                          ),
                          Obx(() {
                            return Text(
                              'Pouring water angle',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w900,
                                  color: controller.style.value == 1
                                      ? primaryColor
                                      : primaryColor.withAlpha(100)),
                            );
                          })
                        ].toColumn(mainAxisSize: MainAxisSize.min)),
                    const SizedBox(
                      width: 10,
                    ),
                    Expanded(
                        child: <Widget>[
                          Obx(() {
                            return Container(
                              width: 34,
                              height: 34,
                              decoration: BoxDecoration(
                                  color: controller.style.value == 2
                                      ? primaryColor
                                      : primaryColor.withAlpha(100),
                                  borderRadius: BorderRadius.circular(17)),
                              alignment: Alignment.center,
                              child: const Text(
                                '3',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w900),
                              ),
                            );
                          }),
                          const SizedBox(
                            height: 10,
                          ),
                          Obx(() {
                            return Text(
                              'Record feelings',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w900,
                                  color: controller.style.value == 2
                                      ? primaryColor
                                      : primaryColor.withAlpha(100)),
                            );
                          })
                        ].toColumn(mainAxisSize: MainAxisSize.min))
                  ].toRow(),
                  const SizedBox(
                    height: 30,
                  ),
                  <Widget>[
                    Obx(() {
                      return Visibility(
                        visible: controller.style.value == 1,
                        child: Image.asset('assets/icon4.png'),
                      );
                    }),
                    Obx(() {
                      return Transform.rotate(
                        angle: controller.tiltAngle.value,
                        child: Container(
                          width: 150,
                          height: 250,
                          child: Obx(() {
                            return CustomPaint(
                              painter: BottlePainter(
                                waterLevel: controller.waterLevel.value,
                                tiltAngle: controller.tiltAngle.value,
                              ),
                            );
                          }),
                        ),
                      );
                    }),
                    Obx(() {
                      return Visibility(
                        visible: controller.style.value == 1,
                        child: Image.asset('assets/icon5.png'),
                      );
                    }),
                  ]
                      .toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween)
                      .marginSymmetric(horizontal: 20),
                  Obx(() {
                    return Visibility(
                        visible: controller.style.value == 0,
                        child: Align(
                          alignment: Alignment.center,
                          child: Wrap(
                              spacing: 40,
                              runSpacing: 40,
                              children: List.generate(
                                  4,
                                      (idx) =>
                                      InkWell(
                                        onTap: () {
                                          controller.style.value = 1;
                                          controller.type = idx;
                                          controller.startListening();
                                        },
                                        child: <Widget>[
                                          Image.asset('assets/icon$idx.png'),
                                          Text(moodTypes[idx])
                                        ].toColumn(
                                            mainAxisSize: MainAxisSize.min),
                                      ))).marginOnly(top: 30),
                        ));
                  }),
                  Obx(() {
                    return Visibility(
                        visible: controller.style.value == 1,
                        child: <Widget>[
                          const Text(
                            'Tilt the phone left and right to pour water',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 23, fontWeight: FontWeight.w900),
                          ),
                          Obx(() {
                            return Text(
                                '${((1 - controller.waterLevel.value) * 100).toStringAsFixed(1)} %',
                                style: const TextStyle(
                                    fontSize: 23,
                                    fontWeight: FontWeight.w900))
                                .marginSymmetric(vertical: 15);
                          }),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Obx(() {
                              return LinearProgressIndicator(
                                value: 1 - controller.waterLevel.value,
                                backgroundColor: const Color(0xffcecece),
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  primaryColor,
                                ),
                                minHeight: 20,
                                borderRadius: BorderRadius.circular(10),
                              );
                            }),
                          ),
                        ]
                            .toColumn(mainAxisSize: MainAxisSize.min)
                            .marginOnly(top: 30));
                  })
                ].toColumn(),
              ),
            ),
          ),
          Obx(() {
            return Visibility(
                visible: controller.isShowCheck.value,
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  child: <Widget>[
                    Image.asset('assets/icon6.png'),
                    const Text(
                      'The water has been emptied',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.w900,
                          color: Colors.white),
                    ).marginSymmetric(vertical: 20),
                    Container(
                      width: 260,
                      height: 76,
                      alignment: Alignment.center,
                      child: const Text(
                        'Start record',
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                            color: Colors.white),
                      ),
                    )
                        .decorated(
                        color: primaryColor,
                        borderRadius: BorderRadius.circular(38))
                        .gestures(onTap: () {
                      controller.isShowCheck.value = false;
                      controller.style.value = 2;
                    })
                  ].toColumn(mainAxisAlignment: MainAxisAlignment.center),
                ).decorated(color: Colors.black.withAlpha(125)));
          }),
          Obx(() {
            return Visibility(
                visible: controller.style.value == 2,
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  child: SafeArea(
                      child: <Widget>[
                        const Text(
                          'Start record',
                          style:
                          TextStyle(fontSize: 38, fontWeight: FontWeight.w900),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Expanded(
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(12),
                              child: EmotionalTextField(
                                  padding: const EdgeInsets.all(12),
                                  value: controller.content,
                                  textAlign: TextAlign.start,
                                  hintText: 'Record the feelings of release...',
                                  maxLines: 30,
                                  maxLength: 500,
                                  onChange: (v) {
                                    controller.content = v;
                                  }),
                            ).decorated(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20))),
                        const SizedBox(
                          height: 20,
                        ),
                        <Widget>[
                          Expanded(
                              child: Container(
                                height: 76,
                                alignment: Alignment.center,
                                child: const Text(
                                  'Save',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w900),
                                ),
                              )
                                  .decorated(
                                  color: primaryColor,
                                  borderRadius: BorderRadius.circular(38))
                                  .gestures(onTap: () {
                                controller.addData();
                              })),
                          const SizedBox(
                            width: 10,
                          ),
                          Expanded(
                              child: Container(
                                height: 76,
                                alignment: Alignment.center,
                                child: const Text(
                                  'Restart',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w900),
                                ),
                              )
                                  .decorated(
                                  color: Colors.red,
                                  borderRadius: BorderRadius.circular(38))
                                  .gestures(onTap: () {
                                controller.restart();
                              }))
                        ].toRow().marginOnly(bottom: 10)
                      ].toColumn().marginSymmetric(horizontal: 20)),
                ).decorated(color: bgColor));
          })
        ].toStack(alignment: Alignment.topCenter),
      ),
    );
  }
}
