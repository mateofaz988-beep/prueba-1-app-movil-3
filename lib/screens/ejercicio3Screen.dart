import 'package:flutter/material.dart';

class Ejercicio3Screen extends StatefulWidget {
  const Ejercicio3Screen({super.key});

  @override
  State<Ejercicio3Screen> createState() => _Ejercicio3ScreenState();
}

class _Ejercicio3ScreenState extends State<Ejercicio3Screen> {
  final _volumenCtrl = TextEditingController();
  final _tiempoCtrl = TextEditingController();
  final _factorCtrl = TextEditingController();
  String _resultado = '';

  @override
  void dispose() {
    _volumenCtrl.dispose();
    _tiempoCtrl.dispose();
    _factorCtrl.dispose();
    super.dispose();
  }

  void _calcularGotas() {
    double? volumen = double.tryParse(_volumenCtrl.text);
    double? tiempo = double.tryParse(_tiempoCtrl.text);
    double? factor = double.tryParse(_factorCtrl.text);

    if (volumen == null || tiempo == null || factor == null) return;

    if (tiempo == 0) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Error'),
          content: const Text('el tiempo debe ser mayor a 0.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('aceptar'),
            ),
          ],
        ),
      );
      return;
    }

    double gotas = (volumen * factor) / (tiempo * 60);
    setState(() {
      _resultado = 'Gotas/min = ${gotas.toStringAsFixed(2)}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const Text(
            'Cálculo de Gotas por Minuto',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _volumenCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Volumen a infundir (mL)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _tiempoCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Tiempo (horas)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _factorCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Factor de goteo (gotas/mL)',
              hintText: 'Ej: 20 para macrogotero',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _calcularGotas,
              child: const Text('Calcular'),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            _resultado,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
