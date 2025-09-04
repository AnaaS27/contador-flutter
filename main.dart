import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Clase principal de la aplicación
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contador Flutter',
      debugShowCheckedModeBanner: false, // Quita el banner "DEBUG"
      theme: ThemeData(
        primarySwatch: Colors.red, //cambio #1
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.pinkAccent, // Color de fondo de los botones
            foregroundColor: Colors.white, // Color del texto
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      home: const MyHomePage(),
    );
  }
}

// Clase para la página principal, que manejará el estado del contador
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // Variable para almacenar el valor del contador
  int _counter = 0;

  // Función para incrementar el contador
  void _incrementCounter() {
    setState(() {
      if (_counter < 100) _counter++; //cambio #2.1
    });
  }

  // Función para disminuir el contador 
  void _decrementCounter() {
    setState(() {
      if(_counter > 0)_counter--; //cambio 2
    });
  }

  // Funcion para reiniciar el contador - cambio #3
  void _restart() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurpleAccent, //cambio 1
      appBar: AppBar(
      backgroundColor: Colors.deepPurpleAccent, //cambio 1
        title: const Text('Mi Contador Personal'),
         //Cambio #4
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'Valor del contador:',
              style: TextStyle(fontSize: 20),
            ),
            Text(
              '$_counter',
              style: const TextStyle(
                  fontSize: 100, fontWeight: FontWeight.bold), //cambio #1.1
            ),

            //cambio #5: mostrar mensaje si es negativo
            //if (_counter < 0)
              //const Text('¡El contador es negativo!',
                //style: TextStyle(
                  //fontSize: 18,
                  //color: Colors.red,
                  //fontWeight: FontWeight.bold,
                //),
              //),

            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _decrementCounter,
                  child: const Text('Disminuir'),
                ),
                const SizedBox(width: 30), //cambio #4.1
                ElevatedButton(
                  onPressed: _incrementCounter,
                  child: const Text('Incrementar'),
                ),
                const SizedBox(width: 30), //cambio #4.1
                ElevatedButton(
                  onPressed: _restart,
                  child: const Text('Reiniciar'), //cambio #3
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
 
