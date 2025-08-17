import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mis Pasos',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const PhoneHomePage(),
    );
  }
}

class PhoneHomePage extends StatelessWidget {
  const PhoneHomePage({super.key});

  final int steps = 3348;
  final int goal = 10000;

  @override
  Widget build(BuildContext context) {
    double percent = steps / goal;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Encabezado
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Mis Pasos",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Hoy - Lun 22 may",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                  const Icon(Icons.settings, color: Colors.black54),
                ],
              ),
              const SizedBox(height: 40),

              // Círculo de pasos
              Center(
                child: CircularPercentIndicator(
                  radius: 100.0,
                  lineWidth: 12.0,
                  percent: percent,
                  progressColor: Colors.deepPurple,
                  backgroundColor: Colors.grey.shade300,
                  circularStrokeCap: CircularStrokeCap.round,
                  center: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "$steps",
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        "Pasos",
                        style: TextStyle(fontSize: 16, color: Colors.black54),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 15),

              // Objetivo
              Center(
                child: Text(
                  "$goal Objetivo",
                  style: const TextStyle(color: Colors.black54),
                ),
              ),
              const SizedBox(height: 40),

              // Info de distancia, duración, calorías
              buildInfoRow(Icons.directions_walk, "Distancia", "5,4 km"),
              const SizedBox(height: 20),
              buildInfoRow(Icons.access_time, "Duración", "1h 12 min"),
              const SizedBox(height: 20),
              buildInfoRow(Icons.local_fire_department, "Calorías", "270 kcal"),

              const Spacer(),

              // Botón para ir a StatsPage
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const StatsPage(),
                      ),
                    );
                  },
                  child: const Text(
                    "Ver Estadísticas",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 28, color: Colors.black87),
        const SizedBox(width: 15),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ),
        Text(
          value,
          style: const TextStyle(fontSize: 16, color: Colors.black87),
        ),
      ],
    );
  }
}

/// Página de estadísticas con estilo moderno
class StatsPage extends StatelessWidget {
  const StatsPage({super.key});

  final List<Map<String, String>> data = const [
    {
      "day": "Lunes",
      "distance": "5,4 km",
      "time": "1h 12 min",
      "kcal": "270 kcal",
    },
    {
      "day": "Martes",
      "distance": "5,2 km",
      "time": "1h 06 min",
      "kcal": "230 kcal",
    },
    {
      "day": "Miércoles",
      "distance": "6,4 km",
      "time": "1h 35 min",
      "kcal": "350 kcal",
    },
    {
      "day": "Jueves",
      "distance": "4,9 km",
      "time": "1h 00 min",
      "kcal": "170 kcal",
    },
    {
      "day": "Viernes",
      "distance": "5,8 km",
      "time": "1h 21 min",
      "kcal": "310 kcal",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Mis datos",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12.0),
            child: Icon(Icons.settings, color: Colors.black),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Hoy - Lun 22 may",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 16),

            // Encabezados
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                Icon(Icons.directions_walk, size: 18, color: Colors.black87),
                Icon(Icons.access_time, size: 18, color: Colors.black87),
                Icon(
                  Icons.local_fire_department,
                  size: 18,
                  color: Colors.black87,
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Lista de datos
            Expanded(
              child: ListView.builder(
                itemCount: data.length,
                itemBuilder: (context, index) {
                  final item = data[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          item["day"]!,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          item["distance"]!,
                          style: const TextStyle(fontSize: 14),
                        ),
                        Text(
                          item["time"]!,
                          style: const TextStyle(fontSize: 14),
                        ),
                        Text(
                          item["kcal"]!,
                          style: const TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 12),

            // Mini calendario
            const Text(
              "Días Anteriores",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black54),
              ),
              child: Column(
                children: [
                  const Text(
                    "Junio 2025",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Table(
                    border: TableBorder.all(color: Colors.black26),
                    children: [
                      TableRow(
                        children:
                            ["LUN", "MAR", "MIE", "JUE", "VIE", "SAB", "DOM"]
                                .map(
                                  (e) => Center(
                                    child: Padding(
                                      padding: const EdgeInsets.all(4),
                                      child: Text(e),
                                    ),
                                  ),
                                )
                                .toList(),
                      ),
                      ...List.generate(
                        5,
                        (row) => TableRow(
                          children: List.generate(7, (col) {
                            return Center(
                              child: Padding(
                                padding: const EdgeInsets.all(4),
                                child: Text("${row * 7 + col + 1}"),
                              ),
                            );
                          }),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
