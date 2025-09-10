import 'dart:math';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../models/horoscope.dart';

class HoroscopeController extends GetxController {
  var selectedSign = ''.obs;

  var currentHoroscope = Rxn<Horoscope>();

  var history = <Horoscope>[].obs;

  var isLoading = false.obs;

  final List<Horoscope> horoscopes = [
    Horoscope(
      signo: "Aries",
      descripcion:
          "Hoy tendrás mucha energía y motivación para nuevos proyectos.",
      suerte: "Alta",
    ),
    Horoscope(
      signo: "Tauro",
      descripcion:
          "Un buen día para disfrutar con la familia y tomar decisiones con calma.",
      suerte: "Media",
    ),
    Horoscope(
      signo: "Géminis",
      descripcion:
          "Tu creatividad estará al máximo, ideal para trabajar en tus ideas.",
      suerte: "Alta",
    ),
    Horoscope(
      signo: "Cáncer",
      descripcion:
          "Momento ideal para reflexionar y cuidar tu salud emocional.",
      suerte: "Baja",
    ),
    Horoscope(
      signo: "Leo",
      descripcion:
          "La confianza será tu mejor aliada hoy. Aprovecha oportunidades.",
      suerte: "Alta",
    ),
    Horoscope(
      signo: "Virgo",
      descripcion:
          "Tu organización te ayudará a resolver problemas pendientes.",
      suerte: "Media",
    ),
    Horoscope(
      signo: "Libra",
      descripcion: "Equilibrio y armonía estarán presentes en tu entorno.",
      suerte: "Alta",
    ),
    Horoscope(
      signo: "Escorpio",
      descripcion:
          "Un día para dejar atrás rencores y abrirte a nuevas experiencias.",
      suerte: "Baja",
    ),
    Horoscope(
      signo: "Sagitario",
      descripcion: "La aventura te llama, aprovecha para aprender algo nuevo.",
      suerte: "Alta",
    ),
    Horoscope(
      signo: "Capricornio",
      descripcion: "El esfuerzo dará frutos en tu vida profesional.",
      suerte: "Media",
    ),
    Horoscope(
      signo: "Acuario",
      descripcion: "Tu originalidad será reconocida por los demás.",
      suerte: "Alta",
    ),
    Horoscope(
      signo: "Piscis",
      descripcion: "Escucha a tu intuición, será tu mejor guía hoy.",
      suerte: "Alta",
    ),
  ];

  void selectSign(String signo) async {
    selectedSign.value = signo;
    isLoading.value = true;

    await Future.delayed(const Duration(seconds: 1));

    final result = horoscopes.firstWhere(
      (h) => h.signo == signo,
      orElse: () => Horoscope(
        signo: signo,
        descripcion: "No hay información disponible.",
        suerte: "Desconocida",
      ),
    );

    currentHoroscope.value = result;
    history.add(result);
    isLoading.value = false;

    Get.snackbar(
      "🔮 Consulta lista",
      "Has leído tu horóscopo de $signo",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color.fromARGB(255, 229, 204, 255),
      colorText: const Color.fromARGB(255, 65, 0, 104),
    );
  }

  void refreshLuck() {
    if (currentHoroscope.value != null) {
      List<String> niveles = ["Baja", "Media", "Alta", "Muy Alta"];
      String nuevaSuerte = niveles[Random().nextInt(niveles.length)];

      currentHoroscope.value = Horoscope(
        signo: currentHoroscope.value!.signo,
        descripcion: currentHoroscope.value!.descripcion,
        suerte: nuevaSuerte,
      );
    }
  }
}
