import 'package:flutter/material.dart';
import 'dart:math';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Práctica 5 - Menú Integrado',
      theme: ThemeData(primarySwatch: Colors.blue),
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
  final List<Widget> _screens = const [
    WelcomeScreen(),
    CounterApp(),
    HolaMundoConBotones(),
    Practica4(),
    PantallaRegistro(),
    RockPaperScissorsGame(),
  ];

  final List<String> _screenTitles = [
    "Bienvenida",
    "Contador Básico",
    "Hola Mundo con Botones",
    "Generador Hola Mundo",
    "Formulario de Registro",
    "Piedra, Papel o Tijera",
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_screenTitles[_selectedIndex]),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    'Menú de Prácticas',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Explora todas las funcionalidades',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home, color: Colors.blue),
              title: const Text('Inicio'),
              onTap: () => _onItemTapped(0),
            ),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.looks_one, color: Colors.blue),
              title: const Text('Práctica 1 - Contador'),
              onTap: () => _onItemTapped(1),
            ),
            ListTile(
              leading: const Icon(Icons.looks_two, color: Colors.blue),
              title: const Text('Práctica 2 - Hola Mundo'),
              onTap: () => _onItemTapped(2),
            ),
            ListTile(
              leading: const Icon(Icons.looks_3, color: Colors.blue),
              title: const Text('Práctica 3 - Generador'),
              onTap: () => _onItemTapped(3),
            ),
            ListTile(
              leading: const Icon(Icons.looks_4, color: Colors.blue),
              title: const Text('Práctica 4 - Formulario'),
              onTap: () => _onItemTapped(4),
            ),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.sports_esports, color: Colors.orange),
              title: const Text('Juego: Piedra, Papel o Tijera'),
              onTap: () => _onItemTapped(5),
            ),
          ],
        ),
      ),
      body: _screens[_selectedIndex],
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.blue.shade100, Colors.blue.shade300],
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.auto_awesome, size: 80, color: Colors.blue),
            const SizedBox(height: 20),
            const Text(
              '¡Bienvenido/a!',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 20),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                'Explora las diferentes prácticas de Flutter y diviértete con el juego de Piedra, Papel o Tijera.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, color: Colors.blueGrey),
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: () => context
                  .findAncestorStateOfType<_HomeScreenState>()
                  ?._onItemTapped(5),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              icon: const Icon(Icons.sports_esports),
              label: const Text('Jugar Ahora'),
            ),
            const SizedBox(height: 20),
            OutlinedButton.icon(
              onPressed: () => Scaffold.of(context).openDrawer(),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.blue,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              icon: const Icon(Icons.menu),
              label: const Text('Ver Menú Completo'),
            ),
          ],
        ),
      ),
    );
  }
}

class CounterApp extends StatefulWidget {
  const CounterApp({super.key});

  @override
  State<CounterApp> createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> {
  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Has pulsado el botón esta cantidad de veces:',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18),
            ),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => _counter++),
        tooltip: 'Incrementar',
        child: const Icon(Icons.add),
      ),
    );
  }
}

class HolaMundoConBotones extends StatefulWidget {
  const HolaMundoConBotones({super.key});

  @override
  State<HolaMundoConBotones> createState() => _HolaMundoConBotonesState();
}

class _HolaMundoConBotonesState extends State<HolaMundoConBotones> {
  bool _showText = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_showText)
              for (int i = 0; i < 10; i++)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: Text(
                    '¡Hola Mundo!',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue[800],
                    ),
                  ),
                ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => setState(() => _showText = !_showText),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: Text(
                _showText ? 'Ocultar' : 'Mostrar 10 Hola Mundo',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Practica4 extends StatefulWidget {
  const Practica4({super.key});

  @override
  State<Practica4> createState() => _Practica4State();
}

class _Practica4State extends State<Practica4> {
  int _counter = 0;
  final List<String> _helloList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            height: 200,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () => setState(() {
                      for (int i = 0; i < 10; i++)
                        _helloList.add('Hola Mundo ${_helloList.length + 1}');
                      _counter += 10;
                    }),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 30,
                        vertical: 15,
                      ),
                      textStyle: const TextStyle(fontSize: 18),
                    ),
                    child: const Text('Generar 10 Hola Mundo'),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => setState(() {
                      _helloList.add('Hola Mundo ${_helloList.length + 1}');
                      _counter++;
                    }),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 30,
                        vertical: 15,
                      ),
                      textStyle: const TextStyle(fontSize: 18),
                    ),
                    child: const Text('Generar 1 Hola Mundo'),
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(10),
            color: Colors.blue[50],
            child: Text(
              'Total de "Hola Mundo": $_counter',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: _helloList.isEmpty
                ? const Center(
                    child: Text(
                      'Presiona un botón para generar Hola Mundos',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    itemCount: _helloList.length,
                    itemBuilder: (context, index) => ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        child: Text('${index + 1}'),
                      ),
                      title: Text(_helloList[index]),
                    ),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() {
          _helloList.clear();
          _counter = 0;
        }),
        tooltip: 'Reiniciar',
        backgroundColor: Colors.red,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}

class PantallaRegistro extends StatefulWidget {
  const PantallaRegistro({super.key});

  @override
  State<PantallaRegistro> createState() => _PantallaRegistroState();
}

class _PantallaRegistroState extends State<PantallaRegistro> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _acceptTerms = false;
  bool _showPassword = false;
  bool _showConfirmPassword = false;

  @override
  void dispose() {
    _nombreController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _enviarFormulario() {
    if (_formKey.currentState!.validate()) {
      if (!_acceptTerms) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Debe aceptar los términos y condiciones'),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 2),
          ),
        );
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Registrado: ${_nombreController.text} (${_emailController.text})',
          ),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  void _limpiarFormulario() {
    _formKey.currentState?.reset();
    _nombreController.clear();
    _emailController.clear();
    _passwordController.clear();
    _confirmPasswordController.clear();
    setState(() {
      _acceptTerms = false;
      _showPassword = false;
      _showConfirmPassword = false;
    });
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('El formulario se borró correctamente'),
        backgroundColor: Colors.orange,
        duration: Duration(seconds: 2),
      ),
    );
  }

  String? _validarNombre(String? value) => (value == null || value.isEmpty)
      ? 'El nombre es obligatorio'
      : (value.length < 3)
      ? 'Mínimo 3 caracteres'
      : null;

  String? _validarEmail(String? value) {
    if (value == null || value.isEmpty) return 'El email es obligatorio';
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return !emailRegex.hasMatch(value) ? 'Formato de email inválido' : null;
  }

  String? _validarPassword(String? value) => (value == null || value.isEmpty)
      ? 'La contraseña es obligatoria'
      : (value.length < 6)
      ? 'Mínimo 6 caracteres'
      : null;

  String? _validarConfirmPassword(String? value) =>
      (value == null || value.isEmpty)
      ? 'Confirme su contraseña'
      : (value != _passwordController.text)
      ? 'Las contraseñas no coinciden'
      : null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: _nombreController,
                  decoration: const InputDecoration(
                    labelText: 'Nombre',
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.name,
                  textInputAction: TextInputAction.next,
                  validator: _validarNombre,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _emailController,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.email),
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  validator: _validarEmail,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _passwordController,
                  decoration: InputDecoration(
                    labelText: 'Contraseña',
                    prefixIcon: const Icon(Icons.lock),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _showPassword ? Icons.visibility : Icons.visibility_off,
                      ),
                      onPressed: () =>
                          setState(() => _showPassword = !_showPassword),
                    ),
                    border: const OutlineInputBorder(),
                  ),
                  obscureText: !_showPassword,
                  textInputAction: TextInputAction.next,
                  validator: _validarPassword,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _confirmPasswordController,
                  decoration: InputDecoration(
                    labelText: 'Confirmar contraseña',
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _showConfirmPassword
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed: () => setState(
                        () => _showConfirmPassword = !_showConfirmPassword,
                      ),
                    ),
                    border: const OutlineInputBorder(),
                  ),
                  obscureText: !_showConfirmPassword,
                  textInputAction: TextInputAction.done,
                  validator: _validarConfirmPassword,
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Checkbox(
                      value: _acceptTerms,
                      onChanged: (value) =>
                          setState(() => _acceptTerms = value!),
                    ),
                    const Expanded(
                      child: Text('Acepto los términos y condiciones'),
                    ),
                  ],
                ),
                if (!_acceptTerms)
                  const Padding(
                    padding: EdgeInsets.only(left: 16.0, top: 4.0),
                    child: Text(
                      'Debe aceptar los términos y condiciones',
                      style: TextStyle(color: Colors.red, fontSize: 12),
                    ),
                  ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: _enviarFormulario,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 15,
                        ),
                        textStyle: const TextStyle(fontSize: 18),
                      ),
                      child: const Text('Enviar'),
                    ),
                    OutlinedButton(
                      onPressed: _limpiarFormulario,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 15,
                        ),
                        textStyle: const TextStyle(fontSize: 18),
                      ),
                      child: const Text('Limpiar'),
                    ),
                  ],
                ),
              ],
            ),
          ),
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

  void resetScores() => setState(() {
    userScore = 0;
    deviceScore = 0;
    resultMessage = "¡Elige una opción!";
    showResult = false;
    userChoice = "";
    deviceChoice = "";
  });

  Widget _buildChoiceButton(String choice, IconData icon, Color color) {
    return ElevatedButton(
      onPressed: () => playGame(choice),
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        backgroundColor: color,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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

  Widget _buildChoiceImage(String choice) {
    Map<String, IconData> choiceIcons = {
      "Piedra": Icons.radio_button_checked,
      "Papel": Icons.layers,
      "Tijera": Icons.content_cut,
    };
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(choiceIcons[choice], size: 40, color: Colors.blue),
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
            Card(
              elevation: 4,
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
                          _buildChoiceImage(userChoice),
                          const SizedBox(height: 5),
                          Text(userChoice),
                        ],
                      ),
                      Column(
                        children: [
                          const Text(
                            "Dispositivo",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 10),
                          _buildChoiceImage(deviceChoice),
                          const SizedBox(height: 5),
                          Text(deviceChoice),
                        ],
                      ),
                    ],
                  ),
                ],
              )
            else
              Text(
                resultMessage,
                style: const TextStyle(fontSize: 24),
                textAlign: TextAlign.center,
              ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildChoiceButton(
                  "Piedra",
                  Icons.radio_button_checked,
                  Colors.blue,
                ),
                _buildChoiceButton("Papel", Icons.layers, Colors.green),
                _buildChoiceButton("Tijera", Icons.content_cut, Colors.orange),
              ],
            ),
            ElevatedButton.icon(
              onPressed: resetScores,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              icon: const Icon(Icons.refresh),
              label: const Text("Reiniciar Marcador"),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
