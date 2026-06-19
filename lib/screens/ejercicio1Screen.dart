import 'package:flutter/material.dart';

class Ejercicio1Screen extends StatefulWidget {
  const Ejercicio1Screen({super.key});

  @override
  State<Ejercicio1Screen> createState() => _Ejercicio1ScreenState();
}

class _Ejercicio1ScreenState extends State<Ejercicio1Screen> {
  final _sistolicaCtrl = TextEditingController();
  final _diastolicaCtrl = TextEditingController();
  String _resultado = '';

  @override
  void dispose() {
    _sistolicaCtrl.dispose();
    _diastolicaCtrl.dispose();
    super.dispose();
  }

  void _calcularPAM() {
    double? sistolica = double.tryParse(_sistolicaCtrl.text);
    double? diastolica = double.tryParse(_diastolicaCtrl.text);

    if (sistolica == null || diastolica == null) return;

    if (sistolica < diastolica) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Error'),
          content: const Text('Error: valores inválidos.'),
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

    double pam = diastolica + (sistolica - diastolica) / 3;
    setState(() {
      _resultado = 'PAM = ${pam.toStringAsFixed(2)} mmHg';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const Text(
            'Presión Arterial Media (PAM)',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _sistolicaCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Presión sistólica (mmHg)',
              hintText: 'Ej: 120',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _diastolicaCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Presión diastólica (mmHg)',
              hintText: 'Ej: 80',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _calcularPAM,
              child: const Text('Calcular PAM'),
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
