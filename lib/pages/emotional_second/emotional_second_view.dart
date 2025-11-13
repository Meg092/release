import 'package:emotional_release/main.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:styled_widget/styled_widget.dart';

import 'emotional_second_logic.dart';

class EmotionalSecondPage extends GetView<EmotionalSecondLogic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: SafeArea(
            child: <Widget>[
          const Text(
            'Release record',
            style: TextStyle(fontSize: 38, fontWeight: FontWeight.w900),
          ),
          Expanded(child: Obx(() {
            return controller.list.isEmpty
                ? const Center(
              child: Text('No data'),
            )
                : ListView.builder(
                padding: const EdgeInsets.all(15),
                itemCount: controller.list.length,
                itemBuilder: (_, index) {
                  final entity = controller.list[index];
                  return Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(15),
                    child: <Widget>[
                      <Widget>[
                        Image.asset('assets/icon${entity.type}.png'),
                        Text(
                          moodTypes[entity.type],
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w900),
                        )
                      ].toColumn(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min),
                      Container(width: 1,height: 70,).decorated(color: Colors.grey[300]).marginSymmetric(horizontal: 10),
                      Expanded(
                          child: <Widget>[
                            Text(
                              entity.createdTimeStr,
                              style: const TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w500),
                            ),
                            Text(
                              entity.content,
                              style: const TextStyle(color: Color(0xff555555)),
                            )
                          ].toColumn(
                              crossAxisAlignment: CrossAxisAlignment.start))
                    ].toRow(),
                  ).decorated(color: Colors.white,borderRadius: BorderRadius.circular(10)).marginOnly(bottom: 10);
                });
          }))
        ].toColumn()),
      ),
    );
  }
}
