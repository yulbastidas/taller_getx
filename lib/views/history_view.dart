import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/horoscope_controller.dart';

class HistoryView extends StatelessWidget {
  final HoroscopeController controller = Get.find();

  HistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Historial 🔎")),
      body: Obx(() {
        if (controller.history.isEmpty) {
          return const Center(child: Text("Aún no hay consultas."));
        }
        return ListView.builder(
          itemCount: controller.history.length,
          itemBuilder: (context, index) {
            final h = controller.history[index];
            return ListTile(
              title: Text(h.signo),
              subtitle: Text(h.descripcion),
              trailing: Text("Suerte: ${h.suerte}"),
            );
          },
        );
      }),
    );
  }
}
