import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  var players = <String>[].obs;
  var textEditingController = TextEditingController().obs;

  void createPlayer(String name) {
    if (name != "") {
      players.add(name);
      textEditingController.value.clear();
    }
  }

  void removePlayer(String name) {
    players.remove(name);
    log(players.length.toString());
  }
}
