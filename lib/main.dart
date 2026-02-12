import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// =================================================
/// APP PRINCIPAL + TEMA PERSONALIZADO
/// =================================================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Weather UI',

      // 🎨 Tema global de la aplicación
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        primaryColor: Colors.indigo,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          ),
        ),
      ),

      home: const HomeScreen(),
    );
  }
}

/// =================================================
/// PANTALLA PRINCIPAL (DISEÑO CON GRADIENTE)
/// =================================================
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 🎨 Fondo degradado tipo cielo
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff4facfe), Color(0xff6a11cb)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                /// Ciudad
                const Text(
                  "Quito",
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 20),

                /// Icono grande del clima
                const Icon(
                  Icons.wb_sunny_rounded,
                  size: 130,
                  color: Colors.amber,
                ),

                const SizedBox(height: 20),

                /// Temperatura
                const Text(
                  "22°C",
                  style: TextStyle(
                    fontSize: 60,
                    fontWeight: FontWeight.w300,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 40),

                /// Botón para navegar
                ElevatedButton.icon(
                  icon: const Icon(Icons.info_outline),
                  label: const Text("Ver detalles"),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const DetailsScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// =================================================
/// PANTALLA DETALLES (TARJETAS + LISTA MODERNA)
/// =================================================
class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final forecast = [
      {"day": "Lunes", "icon": Icons.cloud, "temp": "20°C"},
      {"day": "Martes", "icon": Icons.grain, "temp": "18°C"},
      {"day": "Miércoles", "icon": Icons.wb_sunny, "temp": "21°C"},
      {"day": "Jueves", "icon": Icons.cloudy_snowing, "temp": "19°C"},
      {"day": "Viernes", "icon": Icons.wb_cloudy, "temp": "22°C"},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Detalles del clima")),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            /// =====================================
            /// TARJETAS (HUMEDAD Y VIENTO)
            /// =====================================
            Row(
              children: [
                Expanded(child: infoCard(Icons.water_drop, "Humedad", "60%")),
                const SizedBox(width: 10),
                Expanded(child: infoCard(Icons.air, "Viento", "10 km/h")),
              ],
            ),

            const SizedBox(height: 25),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Pronóstico semanal",
                style: TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 10),

            /// =====================================
            /// LISTVIEW CON TARJETAS
            /// =====================================
            Expanded(
              child: ListView.builder(
                itemCount: forecast.length,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 4,
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),

                    child: ListTile(
                      leading: Icon(forecast[index]["icon"] as IconData),
                      title: Text(forecast[index]["day"] as String),
                      trailing: Text(
                        forecast[index]["temp"] as String,
                        style: const TextStyle(fontSize: 18),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      /// Botón flotante para volver
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pop(context),
        child: const Icon(Icons.arrow_back),
      ),
    );
  }

  /// =====================================
  /// Widget reutilizable tipo tarjeta
  /// =====================================
  Widget infoCard(IconData icon, String title, String value) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, size: 30),
            const SizedBox(height: 6),
            Text(title),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
