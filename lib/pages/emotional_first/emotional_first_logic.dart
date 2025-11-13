import 'dart:async';
import 'package:emotional_release/db_emotional/emotional_entity.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:emotional_release/db_emotional/db_emotional.dart';
import 'package:get/get.dart';
import 'package:sensors_plus/sensors_plus.dart';

class EmotionalFirstLogic extends GetxController {

  DBEmotional dbEmotional = Get.find();

  var style = 0.obs;
  int type = 0;
  var isShowCheck = false.obs;

  var waterLevel = 1.0.obs;
  var tiltAngle = 0.0.obs;

  String content = '';

  StreamSubscription<GyroscopeEvent>? _gyroscopeSubscription;

  void startListening() {
    _gyroscopeSubscription = gyroscopeEventStream().listen((GyroscopeEvent event) {
      tiltAngle.value = event.x.clamp(-0.8, 0.8);
      _updateWaterLevel();
    });
  }

  void stopListening() {
    _gyroscopeSubscription?.cancel();
  }

  void _updateWaterLevel() {
    if (tiltAngle.value.abs() > 0.1) {
      double drainRate = 0.03 * tiltAngle.value.abs();

      waterLevel.value = (waterLevel.value - drainRate).clamp(0.0, 1.0);
    }
    if (waterLevel.value <= 0.0) {
      isShowCheck.value = true;
      stopListening();
      tiltAngle.value = 0.0;
    }
  }

  restart() {
    style.value = 0;
    waterLevel.value = 1.0;
    type = -1;
    content =  '';
  }

  addData() async {
    if (content.isEmpty) {
      Fluttertoast.showToast(msg: 'Please input content');
      return;
    }
    await dbEmotional.insertEmotional(EmotionalEntity(id: 0, createdTime: DateTime.now(), type: type, content: content));
    Fluttertoast.showToast(msg: 'Save Success');
    restart();
  }

  @override
  void onClose() {
    // TODO: implement onClose
    stopListening();
    super.onClose();
  }

}
