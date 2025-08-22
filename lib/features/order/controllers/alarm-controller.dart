import 'dart:async';
import 'dart:developer';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/response/response.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sixam_mart_store/api/api_client.dart';
import 'package:sixam_mart_store/features/order/domain/models/order_model.dart';
import 'package:sixam_mart_store/util/app_constants.dart';
import 'package:http/http.dart' as http;

class AudioPlayerProvider with ChangeNotifier {
  AudioPlayer _audioPlayer = AudioPlayer();

  AudioPlayer get audioPlayer => _audioPlayer;
  Timer? _timer;

  Future<void> playSound(String orderId) async {
    await _audioPlayer.play(AssetSource('notification.mp3'));
    debugPrint("completed in 15 seconds");
    print('completed in 15 seconds');
    checkIfCancelled(orderId);

    _timer = Timer.periodic(const Duration(seconds: 10), (timer) async {
      log('Playing sound after 15 seconds');
      debugPrint("Playing sound after 15 seconds");
      print('Playing sound after 15 seconds');
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.reload();
      bool playing = prefs.getBool('isSoundPlaying') ?? true;
      Timer.periodic(const Duration(seconds: 1), (timer) async {
        print('checking after 1 sec');
        await prefs.reload();
        bool playing = prefs.getBool('isSoundPlaying') ?? true;
        print('object $playing');
        if (!playing) {
          print('disposing');
          _audioPlayer.stop();
          _timer?.cancel();
          timer.cancel();
        }
      });
      print(playing);
      debugPrint(playing.toString());
      if ((_audioPlayer.state != PlayerState.disposed) && playing) {
        print('not dispposed');
        debugPrint('not dispposed');
        print(playing);
        debugPrint(playing.toString());
        _audioPlayer = AudioPlayer();
        _audioPlayer.play(AssetSource('notification.mp3'));
      }
    });
  }

  checkIfCancelled(String id) async {
    Timer.periodic(const Duration(seconds: 5), (timer) async {
      log('checking order status for id :$id');
      Response response = await ApiClient(
          appBaseUrl: AppConstants.baseUrl, sharedPreferences: Get.find())
          .getData("${AppConstants.currentOrderDetailsUri}$id");
      if (response.statusCode == 200) {
        OrderModel orderModel = OrderModel.fromJson(response.body);
        log("current order details :${orderModel.orderStatus}");
        if (orderModel.orderStatus == 'canceled'||
            orderModel.orderStatus == 'confirmed') {
          log('cancelling the order .....');
          SharedPreferences prefs = await SharedPreferences.getInstance();

          prefs.setBool('isSoundPlaying', false);
          // stopSound();
          timer.cancel();
        }
      }
    });
  }

  void stopSound() {
    // Phoenix.rebirth(context);
    log('Sound stopped');
    _timer?.cancel();
    _audioPlayer.dispose();
    log(_timer.toString());
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }
}