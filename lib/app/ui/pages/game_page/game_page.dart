import 'dart:math';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flip_card/flip_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controllers/game_controller.dart';

class GamePage extends GetView<GameController> {
  GamePage(
      {Key? key, required this.players, required this.impo, required this.ans})
      : super(key: key);
  final ans;
  final List<String> players;
  final String impo;
  final random = Random();

  final CarouselSliderController cController = CarouselSliderController();
  @override
  Widget build(BuildContext context) {
    String start = players[random.nextInt(players.length)];
    print(ans);
    return Scaffold(
      appBar: AppBar(
        title: Text("Game Page"),
      ),
      body: Column(
        spacing: 100,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CarouselSlider(
            carouselController: cController,
            disableGesture: true,
            items: players
                    .map(
                      (e) => FlipCard(
                        front: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.blueGrey,
                          ),
                          width: 200,
                          height: 300,
                          child: Center(child: Text(e)),
                        ),
                        back: Container(
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(color: Colors.black),
                              BoxShadow(color: Colors.black),
                              BoxShadow(color: Colors.black)
                            ],
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.blueGrey,
                          ),
                          width: 200,
                          height: 300,
                          child: Center(
                            child: Text(
                              e == impo
                                  ? "You're Imposter\n ${ans['hint']}"
                                  : ans['word'],
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),
                    )
                    .toList() +
                [
                  FlipCard(
                    front: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.blue,
                      ),
                      width: 200,
                      height: 300,
                      child: Center(
                          child: Text(
                        " $start မှစပြောပါ။\n\nဘယ်သူလဲကြည့်ရန်နှိပ်ပါ။",
                      )),
                    ),
                    back: Container(
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(color: Colors.black),
                          BoxShadow(color: Colors.black),
                          BoxShadow(color: Colors.black)
                        ],
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.red,
                      ),
                      width: 200,
                      height: 300,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Center(
                            child: Text(
                              "Imposter is $impo\n စကားလုံးက ${ans['word']}",
                              textAlign: TextAlign.center,
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              Get.back();
                            },
                            child: Text("ပြန်စမယ်။"),
                          )
                        ],
                      ),
                    ),
                  ),
                ],
            options: CarouselOptions(
              enableInfiniteScroll: false,
              scrollDirection: Axis.horizontal,
            ),
          ),
          ElevatedButton(
              onPressed: () async {
                cController.nextPage();
              },
              child: Text("နောက်တစ်ယောက်"))
        ],
      ),
    );
  }
}
