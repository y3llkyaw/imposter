import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:imposter/app/ui/pages/game_page/game_page.dart';
import 'package:imposter/app/controllers/home_controller.dart';

import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

class HomePage extends GetView<HomeController> {
  const HomePage({Key? key}) : super(key: key);

  Future<Map<String, dynamic>> loadJsonData() async {
    // 1. Read the file as a string
    final String jsonString =
        await rootBundle.loadString('assets/data/data.json');

    // 2. Decode into a Map (or List<dynamic> if the root is a JSON array)
    final Map<String, dynamic> data = jsonDecode(jsonString);
    return data;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Imposter"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          spacing: 20,
          children: [
            Obx(
              () => TextField(
                controller: controller.textEditingController.value,
                decoration: InputDecoration(
                    suffix: IconButton(
                        onPressed: () {
                          controller.createPlayer(
                              controller.textEditingController.value.text);
                        },
                        icon: Icon(Icons.add))),
              ),
            ),
            Obx(
              () {
                if (controller.players.isEmpty) {
                  Center(
                    child: SizedBox(
                      child: Text("No Player"),
                    ),
                  );
                }
                return Expanded(
                  child: ListView.builder(
                    itemCount: controller.players.length,
                    itemBuilder: ((context, index) {
                      return ListTile(
                        leading: Text("#${index + 1}"),
                        trailing: IconButton(
                            onPressed: () {
                              controller
                                  .removePlayer(controller.players[index]);
                            },
                            icon: Icon(Icons.remove)),
                        title: Text(controller.players[index]),
                      );
                    }),
                  ),
                );
              },
            ),
            Obx(
              () => ElevatedButton.icon(
                onPressed: controller.players.length > 3
                    ? () async {
                        final random = Random();
                        String randomPlayer = controller
                            .players[random.nextInt(controller.players.length)];
                        Map hello = await loadJsonData();
                        final hi = hello["words"];
                        final ans = hi[random.nextInt(hi.length)];
                        Get.to(
                          GamePage(
                            players: controller.players.value,
                            impo: randomPlayer,
                            ans: ans,
                          ),
                        );
                      }
                    : null,
                icon: Icon(Icons.start),
                label: Text("Start The Game"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
