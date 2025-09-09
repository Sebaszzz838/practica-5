import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Práctica 5',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final List<Widget> _screens = [
    const PlaceholderScreen(title: "Práctica 1", color: Colors.blue),
    const PlaceholderScreen(title: "Práctica 2", color: Colors.green),
    const PlaceholderScreen(title: "Práctica 3", color: Colors.orange),
    const PlaceholderScreen(title: "Práctica 4", color: Colors.purple),
    const RockPaperScissorsGame(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    Navigator.pop(context); // Cierra el drawer después de seleccionar
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Práctica 5 - Menú Hamburguesa'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Menú de Prácticas',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.looks_one),
              title: const Text('Práctica 1'),
              onTap: () => _onItemTapped(0),
            ),
            ListTile(
              leading: const Icon(Icons.looks_two),
              title: const Text('Práctica 2'),
              onTap: () => _onItemTapped(1),
            ),
            ListTile(
              leading: const Icon(Icons.looks_3),
              title: const Text('Práctica 3'),
              onTap: () => _onItemTapped(2),
            ),
            ListTile(
              leading: const Icon(Icons.looks_4),
              title: const Text('Práctica 4'),
              onTap: () => _onItemTapped(3),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.sports_esports),
              title: const Text('Juego: Piedra, Papel o Tijera'),
              onTap: () => _onItemTapped(4),
            ),
          ],
        ),
      ),
      body: _screens[_selectedIndex],
    );
  }
}

class PlaceholderScreen extends StatelessWidget {
  final String title;
  final Color color;

  const PlaceholderScreen({
    super.key,
    required this.title,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: color.withOpacity(0.2),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.build, // Icono de construcción
              size: 64,
              color: color,
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Pantalla en construcción',
              style: TextStyle(
                fontSize: 18,
                fontStyle: FontStyle.italic,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RockPaperScissorsGame extends StatefulWidget {
  const RockPaperScissorsGame({super.key});

  @override
  State<RockPaperScissorsGame> createState() => _RockPaperScissorsGameState();
}

class _RockPaperScissorsGameState extends State<RockPaperScissorsGame> {
  int userScore = 0;
  int deviceScore = 0;
  String resultMessage = "¡Elige una opción!";
  String userChoice = "";
  String deviceChoice = "";
  bool showResult = false;

  void playGame(String userSelection) {
    final random = Random();
    final deviceOptions = ["Piedra", "Papel", "Tijera"];
    final deviceSelection = deviceOptions[random.nextInt(3)];

    setState(() {
      userChoice = userSelection;
      deviceChoice = deviceSelection;
      showResult = true;

      if (userSelection == deviceSelection) {
        resultMessage = "¡Empate!";
      } else if ((userSelection == "Piedra" && deviceSelection == "Tijera") ||
          (userSelection == "Papel" && deviceSelection == "Piedra") ||
          (userSelection == "Tijera" && deviceSelection == "Papel")) {
        resultMessage = "¡Ganaste!";
        userScore++;
      } else {
        resultMessage = "¡Perdiste!";
        deviceScore++;
      }
    });
  }

  void resetScores() {
    setState(() {
      userScore = 0;
      deviceScore = 0;
      resultMessage = "¡Elige una opción!";
      showResult = false;
      userChoice = "";
      deviceChoice = "";
    });
  }

  Widget _buildChoiceButton(String choice, IconData icon) {
    return ElevatedButton(
      onPressed: () => playGame(choice),
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      child: Column(
        children: [
          Icon(icon, size: 36),
          const SizedBox(height: 8),
          Text(choice),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Marcador
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        const Text(
                          "Usuario",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          "$userScore",
                          style: const TextStyle(fontSize: 24),
                        ),
                      ],
                    ),
                    const Text(
                      "VS",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    Column(
                      children: [
                        const Text(
                          "Dispositivo",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          "$deviceScore",
                          style: const TextStyle(fontSize: 24),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Resultado
            if (showResult)
              Column(
                children: [
                  Text(
                    resultMessage,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: resultMessage == "¡Ganaste!"
                          ? Colors.green
                          : resultMessage == "¡Perdiste!"
                          ? Colors.red
                          : Colors.orange,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          const Text(
                            "Tu elección",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 10),
                          Image.asset(
                            'assets/$userChoice.png',
                            width: 80,
                            height: 80,
                            errorBuilder: (context, error, stackTrace) =>
                                Placeholder(
                                  fallbackWidth: 80,
                                  fallbackHeight: 80,
                                  color: Colors.blue,
                                  child: Text(
                                    userChoice[0],
                                    style: const TextStyle(fontSize: 40),
                                  ),
                                ),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          const Text(
                            "Dispositivo",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 10),
                          Image.asset(
                            'assets/$deviceChoice.png',
                            width: 80,
                            height: 80,
                            errorBuilder: (context, error, stackTrace) =>
                                Placeholder(
                                  fallbackWidth: 80,
                                  fallbackHeight: 80,
                                  color: Colors.red,
                                  child: Text(
                                    deviceChoice[0],
                                    style: const TextStyle(fontSize: 40),
                                  ),
                                ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              )
            else
              Text(resultMessage, style: const TextStyle(fontSize: 24)),

            // Botones de opciones
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildChoiceButton("Piedra", Icons.radio_button_checked),
                _buildChoiceButton("Papel", Icons.layers),
                _buildChoiceButton("Tijera", Icons.content_cut),
              ],
            ),

            // Botón de reinicio
            ElevatedButton.icon(
              onPressed: resetScores,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              icon: const Icon(Icons.refresh),
              label: const Text("Reiniciar Marcador"),
            ),
          ],
        ),
      ),
    );
  }
}
