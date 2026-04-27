import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/common/widgets/menu_card.dart';
import '../../../grupo/presentation/screens/grupo_screen.dart';
import '../../../materia/presentation/screens/materia_screen.dart';
import '../../../periodo_academico/presentation/screens/periodo_academico_screen.dart';
import '../state_manager/auth_viewmodel.dart';
import 'auth_screens.dart';

class DashboardDocenteScreen extends StatelessWidget {

  const DashboardDocenteScreen({super.key});


  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthViewModel>();
    return Scaffold(
      appBar: AppBar(
        title: Text(auth.sesion?.nombre ?? '' ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Cerrar sesión',
            onPressed: () async {
              await context.read<AuthViewModel>().cerrarSesion();
              if (!context.mounted) return;
              Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const BienvenidaScreen()),
                  (_) => false);
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Hola, ${auth.sesion?.nombre ?? 'Docente'}',
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text('¿Qué deseas gestionar hoy?',
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: Colors.grey)),
          const SizedBox(height: 28),
          MenuCard(
            icono: Icons.book_outlined,
            titulo: 'Materias',
            subtitulo: 'Gestiona tu catálogo de materias',
            color: Colors.indigo,
            onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const MateriasScreen())),
          ),
          const SizedBox(height: 12),
          MenuCard(
            icono: Icons.calendar_month_outlined,
            titulo: 'Periodos académicos',
            subtitulo: 'Define tus semestres y trimestres',
            color: Colors.teal,
            onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const PeriodosScreen())),
          ),
          const SizedBox(height: 12),
          MenuCard(
            icono: Icons.group_outlined,
            titulo: 'Grupos',
            subtitulo: 'Crea grupos y genera clases automáticamente',
            color: Colors.orange,
            onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const GruposScreen())),
          ),
        ],
      ),
    );
  }
}

