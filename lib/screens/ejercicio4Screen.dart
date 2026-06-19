import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Ejercicio4Screen extends StatefulWidget {
  const Ejercicio4Screen({super.key});

  @override
  State<Ejercicio4Screen> createState() => _Ejercicio4ScreenState();
}

class _Ejercicio4ScreenState extends State<Ejercicio4Screen> {
  // aqui guardo los platillos que vienen de la api
  List<dynamic> platillos = [];
  bool cargando = true;

  @override
  void initState() {
    super.initState();
    cargarDatos();
  }

  // este metodo llama a la api y guarda los datos
  Future<void> cargarDatos() async {
    final response = await http.get(
      Uri.parse('https://jritsqmet.github.io/web-api/menu2.json'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      setState(() {
        platillos = data['platillos'];
        cargando = false;
      });
    } else {
      // si falla igual quito el loading
      setState(() {
        cargando = false;
      });
    }
  }

  // este es el modal que se abre cuando tocas un platillo
  void verDetalle(dynamic platillo) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        // uso DraggableScrollableSheet para que se pueda deslizar hacia arriba
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.6,
          maxChildSize: 0.9,
          builder: (context, scroll) {
            return SingleChildScrollView(
              controller: scroll,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // imagen del platillo
                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        platillo['imagen'],
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (c, e, s) => const Icon(Icons.restaurant, size: 80),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // nombre y datos basicos
                  Text(
                    platillo['nombre'],
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text('Región: ${platillo['region']}'),
                  Text('Precio: \$${platillo['precio']['real']}'),
                  Text('Valoración: ${platillo['valoracion']}/10'),
                  const SizedBox(height: 12),
                  // descripcion del plato
                  const Text('Descripción:', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(platillo['descripcion']),
                  const SizedBox(height: 12),
                  // ingredientes
                  const Text('Ingredientes:', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text((platillo['ingredientes'] as List).join(', ')),
                  const SizedBox(height: 12),
                  // origen del platillo
                  const Text('Historia:', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(platillo['historia']['origen']),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // aqui construyo la lista de platillos
  @override
  Widget build(BuildContext context) {
    // mientras carga muestro un circulo
    if (cargando) {
      return const Center(child: CircularProgressIndicator());
    }

    // cuando ya cargo muestro la lista
    return ListView.builder(
      itemCount: platillos.length,
      itemBuilder: (context, index) {
        var platillo = platillos[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            onTap: () => verDetalle(platillo), // al tocar abre el modal
            leading: Image.network(
              platillo['imagen'],
              width: 55,
              height: 55,
              fit: BoxFit.cover,
              errorBuilder: (c, e, s) => const Icon(Icons.restaurant),
            ),
            title: Text(platillo['nombre']),
            subtitle: Text(platillo['region']),
            trailing: Text('\$${platillo['precio']['real']}'),
          ),
        );
      },
    );
  }
}
