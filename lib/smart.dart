import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

/// Pantalla principal (reloj con pasos + botón)
class WearHomePage extends StatelessWidget {
  const WearHomePage({super.key});

  final int steps = 3348;
  final int goal = 10000;
  final double distance = 5.4; // km
  final String time = "1:12";
  final int calories = 270;

  @override
  Widget build(BuildContext context) {
    double percent = steps / goal;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Indicador circular
            CircularPercentIndicator(
              radius: 40.0,
              lineWidth: 5.0,
              percent: percent,
              progressColor: Colors.blueAccent,
              backgroundColor: Colors.blueGrey.shade900,
              circularStrokeCap: CircularStrokeCap.round,
              center: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "$steps",
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    "Pasos",
                    style: TextStyle(fontSize: 9, color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // Datos debajo del círculo
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  "${distance.toStringAsFixed(1)} km",
                  style: const TextStyle(color: Colors.white70, fontSize: 9),
                ),
                Text(
                  time,
                  style: const TextStyle(color: Colors.white70, fontSize: 9),
                ),
                Text(
                  "$calories kcal",
                  style: const TextStyle(color: Colors.white70, fontSize: 9),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // 🔘 Botón pequeño que lleva al CalorieWidget
            IconButton(
              icon: const Icon(
                Icons.arrow_forward,
                size: 16,
                color: Colors.white,
              ),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CalorieWidget(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// Página de calorías estilo Apple Watch
class CalorieWidget extends StatelessWidget {
  const CalorieWidget({super.key});

  final int calories = 350;
  final int goal = 500;

  @override
  Widget build(BuildContext context) {
    double percent = calories / goal;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularPercentIndicator(
              radius: 45.0,
              lineWidth: 6.0,
              percent: percent,
              progressColor: Colors.redAccent,
              backgroundColor: Colors.grey.shade800,
              circularStrokeCap: CircularStrokeCap.round,
              center: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Hoy",
                    style: TextStyle(fontSize: 10, color: Colors.white70),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    "$calories kcal",
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Mejor rendimiento!!",
              style: TextStyle(color: Colors.white70, fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }
}
