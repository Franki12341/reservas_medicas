import 'package:flutter/material.dart';

import '../config/app_theme.dart';
import '../routes/app_routes.dart';
import '../services/auth_service.dart';

class PatientHomeScreen extends StatelessWidget {
  const PatientHomeScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    await AuthService().logout();

    if (!context.mounted) return;

    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.login,
      (route) => false,
    );
  }

  Widget _buildOptionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 1.5,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 12,
        ),
        leading: CircleAvatar(
          backgroundColor: AppTheme.medicalBlue.withValues(alpha: 0.10),
          child: Icon(icon, color: AppTheme.medicalBlue),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: AppTheme.darkText,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 18),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Inicio Paciente'),
        actions: [
          IconButton(
            onPressed: () => _logout(context),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppTheme.medicalBlue, Color(0xFF1976D2)],
                ),
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.local_hospital, color: Colors.white, size: 42),
                  SizedBox(height: 12),
                  Text(
                    'Centro de Salud San Agustín de Cajas',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Reserva tus citas médicas de manera rápida y segura.',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Servicios disponibles',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.darkText,
              ),
            ),
            const SizedBox(height: 14),
            _buildOptionCard(
              icon: Icons.calendar_month,
              title: 'Reservar cita médica',
              subtitle: 'Selecciona especialidad, fecha y horario.',
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Módulo de reserva será agregado en la siguiente parte.',
                    ),
                  ),
                );
              },
            ),
            _buildOptionCard(
              icon: Icons.history,
              title: 'Historial de citas',
              subtitle: 'Consulta tus citas anteriores y próximas.',
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Módulo de historial será agregado en la siguiente parte.',
                    ),
                  ),
                );
              },
            ),
            _buildOptionCard(
              icon: Icons.notifications,
              title: 'Notificaciones',
              subtitle: 'Recordatorios y confirmaciones de cita.',
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Módulo de notificaciones será agregado después.',
                    ),
                  ),
                );
              },
            ),
            _buildOptionCard(
              icon: Icons.person,
              title: 'Mi perfil',
              subtitle: 'Visualiza y actualiza tus datos personales.',
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Módulo de perfil será agregado después.'),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
