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

    String? mensajeError;
    if (volumen <= 0) {
      mensajeError = 'El volumen debe ser mayor a 0.';
    } else if (tiempo <= 0) {
      mensajeError = 'El tiempo debe ser mayor a 0.';
    } else if (factor <= 0) {
      mensajeError = 'El factor de goteo debe ser mayor a 0.';
    }

    if (mensajeError != null) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Error'),
          content: Text(mensajeError!),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Aceptar'),
            ),
          ],
        ),
      );
      return;
    }

    double gotas = (volumen * factor) / (tiempo * 60);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Resultado'),
        content: Text('Gotas/min = ${gotas.toStringAsFixed(2)}'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Aceptar'),
          ),
        ],
      ),
    );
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
        ],
      ),
    );
  }
}

