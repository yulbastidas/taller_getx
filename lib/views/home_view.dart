import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/horoscope_controller.dart';
import 'chat_view.dart';

class HomeView extends StatelessWidget {
  final HoroscopeController controller = Get.put(HoroscopeController());

  HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Horóscopo ✨")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Obx(
              () => DropdownButton<String>(
                value: controller.selectedSign.value.isEmpty
                    ? null
                    : controller.selectedSign.value,
                hint: const Text("Selecciona tu signo"),
                items: controller.horoscopes
                    .map(
                      (h) => DropdownMenuItem<String>(
                        value: h.signo,
                        child: Text(h.signo),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    controller.selectSign(value);
                  }
                },
              ),
            ),

            const SizedBox(height: 30),

            Obx(() {
              if (controller.currentHoroscope.value == null) {
                return const Text("Elige un signo para ver tu horóscopo");
              } else {
                return Column(
                  children: [
                    Text(
                      controller.currentHoroscope.value!.signo,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      controller.currentHoroscope.value!.descripcion,
                      style: const TextStyle(fontSize: 18),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "Nivel de suerte: ${controller.currentHoroscope.value!.suerte}",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ],
                );
              }
            }),

            const SizedBox(height: 40),

            ElevatedButton.icon(
              onPressed: () => Get.to(() => ChatView()),
              icon: const Icon(Icons.chat, color: Colors.white),
              label: const Text("Hablar con Maestro Astral 🌌"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                textStyle: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
