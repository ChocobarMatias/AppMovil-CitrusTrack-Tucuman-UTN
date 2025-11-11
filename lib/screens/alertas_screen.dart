import 'package:flutter/material.dart';

/// Pantalla de alertas y notificaciones en tiempo real
class AlertasScreen extends StatelessWidget {
  const AlertasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Alertas'),
        backgroundColor: Colors.orange.shade700,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildAlertaCard(
            icon: Icons.warning,
            titulo: 'Desviación detectada',
            mensaje: 'Viaje V-001 se desvió de la ruta',
            fecha: '10:30 AM',
            color: Colors.red,
          ),
          _buildAlertaCard(
            icon: Icons.check_circle,
            titulo: 'Entrega completada',
            mensaje: 'Viaje V-002 finalizó correctamente',
            fecha: '09:15 AM',
            color: Colors.green,
          ),
          _buildAlertaCard(
            icon: Icons.info,
            titulo: 'Nueva caja registrada',
            mensaje: '25 cajas agregadas al viaje V-001',
            fecha: '08:45 AM',
            color: Colors.blue,
          ),
        ],
      ),
    );
  }

  Widget _buildAlertaCard({
    required IconData icon,
    required String titulo,
    required String mensaje,
    required String fecha,
    required Color color,
  }) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(
          titulo,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(mensaje),
            const SizedBox(height: 4),
            Text(
              fecha,
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
          ],
        ),
        isThreeLine: true,
      ),
    );
  }
}
