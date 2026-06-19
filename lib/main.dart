import 'package:flutter/material.dart';
import 'navigation/Navigation.dart';
import 'screens/ejercicio1Screen.dart';
import 'screens/ejercicio2Screen.dart';
import 'screens/ejercicio3Screen.dart';
import 'screens/ejercicio4Screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ejercicios',
      debugShowCheckedModeBanner: false,
      onGenerateRoute: AppRouter.generarRuta,
      home: const PantallaPrincipal(),
    );
  }
}

class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({super.key});

  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  int _tabActual = 0;

  final List<Widget> _pantallas = const [
    Ejercicio1Screen(),
    Ejercicio2Screen(),
    Ejercicio3Screen(),
    Ejercicio4Screen(),
  ];

  void _mostrarInfo() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Informacion'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Título: Ejercicios de programacion'),
            SizedBox(height: 6),
            Text('Programador: Adrian Faz'),
            SizedBox(height: 6),
            Text('Carrera: desarrollo de software'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('prueba 1 :)'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: _mostrarInfo,
          ),
        ],
      ),
      body: _pantallas[_tabActual],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tabActual,
        backgroundColor: Colors.black,
        selectedItemColor: const Color.fromARGB(255, 0, 0, 0),
        unselectedItemColor: const Color.fromARGB(255, 0, 0, 0),
        onTap: (index) {
          setState(() {
            _tabActual = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Ejercicio 1',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.image),
            label: 'Ejercicio 2',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.water_drop),
            label: 'Ejercicio 3',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant_menu),
            label: 'Ejercicio 4',
          ),
        ],
      ),
    );
  }
}
