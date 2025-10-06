import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_learning/home/controller/home_controller.dart';

class MainPage extends StatelessWidget {
   MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    log("quruldi");
    HomeController controller = Get.put(HomeController());

    // Get.put() biz yaratkan controllerni ichidagi hususiyatlarni ishlatishga yordam beradi
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Obx(
               () {
                return Text(
                  "${controller.qiymat.value}",
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 45),
                );
              }
            ),
          ),
          Text("${controller.qiymat.value}"),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        onPressed: () => controller.yanglash(),
        splashColor: Colors.red,
        child: Icon(Icons.add, color: Colors.white, size: 40),
      ),
    );
  }
}
