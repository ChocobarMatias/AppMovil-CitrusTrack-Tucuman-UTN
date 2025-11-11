import 'package:flutter/material.dart';

/// Pantalla de gestión de viajes
class ViajeScreen extends StatelessWidget {
  const ViajeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Viajes'),
        backgroundColor: Colors.orange.shade700,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text(
            'Viajes Activos',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _buildViajeCard(
            context,
            id: 'V-001',
            estado: 'En Curso',
            cajas: 25,
            color: Colors.green,
          ),
          _buildViajeCard(
            context,
            id: 'V-002',
            estado: 'Iniciado',
            cajas: 0,
            color: Colors.blue,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('🚛 Nuevo viaje iniciado')),
          );
        },
        backgroundColor: Colors.orange.shade700,
        icon: const Icon(Icons.add),
        label: const Text('Nuevo Viaje'),
      ),
    );
  }

  Widget _buildViajeCard(
    BuildContext context, {
    required String id,
    required String estado,
    required int cajas,
    required Color color,
  }) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: const Icon(Icons.local_shipping, color: Colors.white),
        ),
        title: Text(
          'Viaje $id',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text('$cajas cajas registradas'),
        trailing: Chip(
          label: Text(estado),
          backgroundColor: color.withOpacity(0.2),
          labelStyle: TextStyle(color: color),
        ),
        onTap: () {
          // TODO: Ver detalles del viaje
        },
      ),
    );
  }
}
