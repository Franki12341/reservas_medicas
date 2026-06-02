import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../config/app_theme.dart';
import '../routes/app_routes.dart';
import '../services/auth_service.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    await AuthService().logout();

    if (!context.mounted) return;

    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.login,
      (route) => false,
    );
  }

  Stream<int> _countCollection(String collection) {
    return FirebaseFirestore.instance
        .collection(collection)
        .snapshots()
        .map((snapshot) => snapshot.docs.length);
  }

  Widget _statCard({
    required String title,
    required Stream<int> stream,
    required IconData icon,
  }) {
    return StreamBuilder<int>(
      stream: stream,
      builder: (context, snapshot) {
        final value = snapshot.data ?? 0;

        return Card(
          color: Colors.white,
          elevation: 1.5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: AppTheme.medicalBlue.withValues(alpha: 0.10),
                  child: Icon(icon, color: AppTheme.medicalBlue),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(fontSize: 15, color: Colors.black54),
                  ),
                ),
                Text(
                  value.toString(),
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.darkText,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _adminOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      color: Colors.white,
      elevation: 1.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 12,
        ),
        leading: CircleAvatar(
          backgroundColor: AppTheme.softGreen.withValues(alpha: 0.12),
          child: Icon(icon, color: AppTheme.softGreen),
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
    final citasStream = _countCollection('citas');
    final usuariosStream = _countCollection('usuarios');
    final horariosStream = _countCollection('horarios');
    final especialidadesStream = _countCollection('especialidades');

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Dashboard Administrador'),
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
            const Text(
              'Resumen general',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppTheme.darkText,
              ),
            ),
            const SizedBox(height: 14),
            _statCard(
              title: 'Usuarios registrados',
              stream: usuariosStream,
              icon: Icons.people,
            ),
            _statCard(
              title: 'Citas registradas',
              stream: citasStream,
              icon: Icons.calendar_month,
            ),
            _statCard(
              title: 'Horarios creados',
              stream: horariosStream,
              icon: Icons.schedule,
            ),
            _statCard(
              title: 'Especialidades',
              stream: especialidadesStream,
              icon: Icons.medical_services,
            ),
            const SizedBox(height: 24),
            const Text(
              'Gestión administrativa',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppTheme.darkText,
              ),
            ),
            const SizedBox(height: 14),
            _adminOption(
              icon: Icons.people_alt,
              title: 'Gestionar pacientes',
              subtitle: 'Visualizar, buscar y actualizar información.',
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Gestión de pacientes se agregará en la siguiente fase.',
                    ),
                  ),
                );
              },
            ),
            _adminOption(
              icon: Icons.calendar_today,
              title: 'Gestionar citas',
              subtitle: 'Confirmar, cancelar y reprogramar citas.',
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Gestión de citas se agregará en la siguiente fase.',
                    ),
                  ),
                );
              },
            ),
            _adminOption(
              icon: Icons.schedule,
              title: 'Gestionar horarios',
              subtitle: 'Crear, modificar y eliminar horarios.',
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Gestión de horarios se agregará en la siguiente fase.',
                    ),
                  ),
                );
              },
            ),
            _adminOption(
              icon: Icons.medical_services,
              title: 'Gestionar especialidades',
              subtitle: 'Medicina, pediatría, obstetricia, odontología y más.',
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Gestión de especialidades se agregará después.',
                    ),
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
