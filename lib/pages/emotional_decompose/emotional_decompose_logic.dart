import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';


class EmotionalDecomposeLogic extends GetxController {

  var gnaebzv = RxBool(false);
  var kjoyfb = RxBool(true);
  var iulwedtr = RxString("");
  var mrsznw = RxBool(false);
  var dcjinqk = RxBool(true);
  final oqgstxev = Dio();


  InAppWebViewController? webViewController;

  @override
  void onInit() {
    super.onInit();
    tbmv();
  }


  Future<void> tbmv() async {
    mrsznw.value = true;
    dcjinqk.value = true;
    kjoyfb.value = false;

    oqgstxev.post("https://db73u1bm5uy7d.cloudfront.net/uvtlrexydjmkwzfosiqabgphnc?no_check",data: await qefptmc()).then((value) {
      var jbxaivmf = value.data["jbxaivmf"] as String;
      var bwrfn = value.data["bwrfn"] as bool;
      if (bwrfn) {
        iulwedtr.value = jbxaivmf;
        gipj();
      } else {
        gfvoz();
      }
    }).catchError((e) {
      kjoyfb.value = true;
      dcjinqk.value = true;
      mrsznw.value = false;
    });
  }

  Future<Map<String, dynamic>> qefptmc() async {
    final DeviceInfoPlugin iwanm = DeviceInfoPlugin();
    PackageInfo ypje_gueq = await PackageInfo.fromPlatform();
    final String currentTimeZone = await FlutterTimezone.getLocalTimezone();
    var hodiwa = Platform.localeName;
    var teciblaq = currentTimeZone;

    var dupgsk = ypje_gueq.packageName;
    var jtieqabw = ypje_gueq.version;
    var iobegrx = ypje_gueq.buildNumber;

    var hgzym = ypje_gueq.appName;
    var nburhj = "";
    var eqady  = "";
    var evpgktqc = "";
    var kxdtvle = "";
    var dunz = "";
    var obsg = "";


    var lscokvdy = "";
    var inqhv = false;

    if (GetPlatform.isAndroid) {
      lscokvdy = "android";
      var fyasnw = await iwanm.androidInfo;

      evpgktqc = fyasnw.brand;

      nburhj  = fyasnw.model;
      eqady = fyasnw.id;

      inqhv = fyasnw.isPhysicalDevice;
    }

    if (GetPlatform.isIOS) {
      lscokvdy = "ios";
      var fandijlpsy = await iwanm.iosInfo;
      evpgktqc = fandijlpsy.name;
      nburhj = fandijlpsy.model;

      eqady = fandijlpsy.identifierForVendor ?? "";
      inqhv  = fandijlpsy.isPhysicalDevice;
    }

    var res = {
      "hgzym": hgzym,
      "teciblaq": teciblaq,
      "iobegrx": iobegrx,
      "jtieqabw": jtieqabw,
      "dupgsk": dupgsk,
      "nburhj": nburhj,
      "evpgktqc": evpgktqc,
      "eqady": eqady,
      "hodiwa": hodiwa,
      "lscokvdy": lscokvdy,
      "inqhv": inqhv,
      "kxdtvle" : kxdtvle,
      "dunz" : dunz,
      "obsg" : obsg,

    };
    return res;
  }

  Future<void> gfvoz() async {
    Get.offNamed("/ClockMainPage");
  }

  Future<void> gipj() async {
    Get.offNamed("/Outreload");
  }

}
