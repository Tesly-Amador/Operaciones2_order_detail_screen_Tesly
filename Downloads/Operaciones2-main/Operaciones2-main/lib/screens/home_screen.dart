// Importa la librería Material Design de Flutter
import 'package:flutter/material.dart';
// Importa el modelo Order desde la carpeta models (usa ../ para subir un nivel)
import '../models/order.dart';
// Importa la pantalla para crear nuevas órdenes
import 'new_order_screen.dart';

import 'order_detail_screen.dart';

import 'order_detail_screen.dart';

// Define HomeScreen como StatefulWidget (widget con estado que puede cambiar)
class HomeScreen extends StatefulWidget {
  // Constructor constante de HomeScreen
  const HomeScreen({super.key});

  // Indica sobrescritura del método createState
  @override
  // Crea y retorna el estado asociado a este widget
  State<HomeScreen> createState() => _HomeScreenState();
}

// Clase privada que maneja el estado de HomeScreen
class _HomeScreenState extends State<HomeScreen> {
  // Lista privada que almacena todas las órdenes creadas (inicialmente vacía)
  final List<Order> _orders = [];

  // Método asíncrono privado para navegar a la pantalla de nueva orden
  Future<void> _goToNewOrder() async {
    // Navega a NewOrderScreen y espera que retorne una Order (nullable)
    final Order? newOrder = await Navigator.push<Order>(
      // Pasa el contexto actual para la navegación
      context,
      // Crea la ruta hacia NewOrderScreen
      MaterialPageRoute(builder: (_) => const NewOrderScreen()),
    );

    // Verifica si se retornó una orden válida (no cancelada)
    if (newOrder != null) {
      // Agrega la nueva orden a la lista y actualiza la UI
      setState(() => _orders.add(newOrder));
      // Muestra un mensaje en la parte inferior de la pantalla
      ScaffoldMessenger.of(context).showSnackBar(
        // El contenido del mensaje de confirmación
        const SnackBar(content: Text('Orden agregada')),
      );
    }
  }

  // Indica sobrescritura del método build
  @override
  // Método que construye la interfaz de la pantalla
  Widget build(BuildContext context) {
    // Retorna un Scaffold (estructura básica de pantalla Material)
  return Scaffold(
  backgroundColor: Colors.white, 
  appBar: AppBar(
    title: const Text(
      'Órdenes de Mantenimiento',
      style: TextStyle(fontWeight: FontWeight.w600),
    ),
    centerTitle: true,
    elevation: 0,
    backgroundColor: Colors.white,
    foregroundColor: Colors.black,
  ),
      // Botón flotante circular en la esquina inferior derecha
      floatingActionButton: FloatingActionButton(
        // Al presionar ejecuta el método para crear nueva orden
        onPressed: _goToNewOrder,
        // Icono "+" dentro del botón flotante
        child: const Icon(Icons.add),
      ),
      // Cuerpo de la pantalla: condicional basado en si hay órdenes
      body: _orders.isEmpty
          // Si no hay órdenes, muestra texto centrado
          ? const Center(child: Text('No hay órdenes registradas'))
          // Si hay órdenes, muestra una lista scrolleable
          : ListView.builder(
              // Padding de 12 pixels en todos los lados de la lista
              padding: const EdgeInsets.all(12),
              // Número de elementos en la lista (cantidad de órdenes)
              itemCount: _orders.length,
              // Constructor de cada elemento de la lista con su índice
              itemBuilder: (context, index) {
                // Obtiene la orden en la posición actual del índice
                final o = _orders[index];
                // Retorna un Card (tarjeta con sombra) para cada orden
               return Container(
  margin: const EdgeInsets.only(bottom: 12),
  decoration: BoxDecoration(
    color: const Color.fromARGB(255, 233, 233, 233),
    borderRadius: BorderRadius.circular(14),
    border: Border.all(color: const Color.fromARGB(255, 186, 186, 190)),
  ),
  child: ListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
    title: Text(
      o.code,
      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
    ),
    subtitle: Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Text(
        '${o.area} • ${o.priority}',
        style: const TextStyle(color: Color(0xFF6B7280)),
      ),
    ),
    trailing: const Icon(
      Icons.chevron_right,
      color: Color(0xFF9CA3AF), // más minimalista
    ),
    onTap: () async {
      final bool? shouldDelete = await Navigator.push<bool>(
        context,
        MaterialPageRoute(builder: (_) => OrderDetailScreen(order: o)),
      );

      if (shouldDelete == true) {
        setState(() => _orders.removeAt(index));

        if (!mounted) return; // quita el warning del context

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Orden eliminada exitosamente')),
        );
      }
    },
  ),
);
              },
            ),
    );
  }
}