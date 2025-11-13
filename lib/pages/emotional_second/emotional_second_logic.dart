import 'package:emotional_release/db_emotional/db_emotional.dart';
import 'package:emotional_release/db_emotional/emotional_entity.dart';
import 'package:get/get.dart';

class EmotionalSecondLogic extends GetxController {

  DBEmotional dbEmotional = Get.find();

  var list = <EmotionalEntity>[].obs;

  void getData() async {
    list.value = await dbEmotional.getEmotionalAllData();
  }

  @override
  void onInit() {
    // TODO: implement onInit
    getData();
    super.onInit();
  }

}
