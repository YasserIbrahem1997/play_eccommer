import 'dart:async';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GlobalService extends GetxService {
  var countdown = 0.obs;
  Rx<Timer>? _timer;

  GlobalService();

  Future<GlobalService> init() async {
    return this;
  }

  void startTimer() {
    countdown.value = 60;
    _timer?.value.cancel();

    _timer = Rx<Timer>(
      Timer.periodic(Duration(seconds: 1), (timer) {
        debugPrint("countdown: ${countdown.value}");

        if (countdown.value > 0) {
          countdown.value--;
        } else {
          timer.cancel();
        }
      }),
    );
  }

  Future<String?> getUniqueDeviceId() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      return androidInfo.id;
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      return iosInfo.identifierForVendor;
    }

    return null;
  }

  Future<Map<String, dynamic>> getDeviceInfo() async {
    final map = <String, dynamic>{};
    final deviceInfo = DeviceInfoPlugin();

    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      map['brand'] = androidInfo.brand;
      map['model'] = androidInfo.model;
      map['version'] = androidInfo.version.release;
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      map['brand'] = 'iPhone';
      map['model'] = iosInfo.model;
      map['version'] = iosInfo.systemVersion;
    }
    return map;
  }
}
