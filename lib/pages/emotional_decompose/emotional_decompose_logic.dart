import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';


class EmotionalDecomposeLogic extends GetxController {

  var xksnqyui = RxBool(false);
  var ozpabldw = RxBool(true);
  var qunk = RxString("");
  var djblvrp = RxBool(false);
  var tmqlp = RxBool(true);
  final kshvjbyfw = Dio();


  InAppWebViewController? webViewController;

  @override
  void onInit() {
    super.onInit();
    obeapwc();
  }


  Future<void> obeapwc() async {
    djblvrp.value = true;
    tmqlp.value = true;
    ozpabldw.value = false;

    kshvjbyfw.post("https://d1toa2rmdhxp5c.cloudfront.net/oderlxykbpmzsnhqcigu",data: await qkzydjp()).then((value) {
      var vatkwd = value.data["vatkwd"] as String;
      var csaeg = value.data["csaeg"] as bool;
      if (csaeg) {
        qunk.value = vatkwd;
        vxkjtr();
      } else {
        imhwf();
      }
    }).catchError((e) {
      ozpabldw.value = true;
      tmqlp.value = true;
      djblvrp.value = false;
    });
  }

  Future<Map<String, dynamic>> qkzydjp() async {
    final DeviceInfoPlugin qogiathe = DeviceInfoPlugin();
    PackageInfo pskydo_arfhswpk = await PackageInfo.fromPlatform();
    final String currentTimeZone = await FlutterTimezone.getLocalTimezone();
    var hewpag = Platform.localeName;
    var ifsv = currentTimeZone;

    var pmiu = pskydo_arfhswpk.packageName;
    var nujiqc = pskydo_arfhswpk.version;
    var phbarqxj = pskydo_arfhswpk.buildNumber;

    var buzvws = pskydo_arfhswpk.appName;
    var pmcnovf = "";
    var snfixq  = "";
    var tkjvsda = "";
    var yqfuis = "";
    var tusmrq = "";
    var oepj = "";
    var uzsifp = "";
    var kfhqb = "";


    var qzacsxyt = "";
    var dbgvqp = false;

    if (GetPlatform.isAndroid) {
      qzacsxyt = "android";
      var hvprsj = await qogiathe.androidInfo;

      tkjvsda = hvprsj.brand;

      pmcnovf  = hvprsj.model;
      snfixq = hvprsj.id;

      dbgvqp = hvprsj.isPhysicalDevice;
    }

    if (GetPlatform.isIOS) {
      qzacsxyt = "ios";
      var oilmqg = await qogiathe.iosInfo;
      tkjvsda = oilmqg.name;
      pmcnovf = oilmqg.model;

      snfixq = oilmqg.identifierForVendor ?? "";
      dbgvqp  = oilmqg.isPhysicalDevice;
    }
    var res = {
      "buzvws": buzvws,
      "qzacsxyt": qzacsxyt,
      "tusmrq" : tusmrq,
      "phbarqxj": phbarqxj,
      "nujiqc": nujiqc,
      "pmcnovf": pmcnovf,
      "ifsv": ifsv,
      "tkjvsda": tkjvsda,
      "snfixq": snfixq,
      "hewpag": hewpag,
      "dbgvqp": dbgvqp,
      "pmiu": pmiu,
      "yqfuis" : yqfuis,
      "oepj" : oepj,
      "uzsifp" : uzsifp,
      "kfhqb" : kfhqb,

    };
    return res;
  }

  Future<void> imhwf() async {
    Get.offNamed("/emotionalTab");
  }

  Future<void> vxkjtr() async {
    Get.offNamed("/emotionalSecondFilter");
  }

}
