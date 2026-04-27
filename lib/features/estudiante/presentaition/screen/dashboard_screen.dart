import 'package:asistencia_app/core/common/widgets/menu_card.dart';
import 'package:asistencia_app/features/auth/presentation/state_manager/auth_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../auth/presentation/screens/auth_screens.dart';
import '../../../inscripcion/presentation/screens/mis_grupos_screen.dart';

class DashboardEstudianteScreen  extends StatelessWidget{
  const DashboardEstudianteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthViewModel>();
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("${auth.sesion?.nombre}"),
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
                icono: Icons.subject,
                titulo: "Grupos",
                subtitulo: "Ver grupos de las materias inscritas",
                color: Colors.blueGrey,
                onTap: ()=>{
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_)=> const MisGruposScreen())
                  )
                }
            ),
            const SizedBox(height: 12),
            MenuCard(
                icono: Icons.add_task,
                titulo: "Inscripcion",
                subtitulo: "Registrate en un nuevo grupo",
                color: Colors.blueGrey,
                onTap: () => {}
            )
          ],
        )

      )
    );
  }

}