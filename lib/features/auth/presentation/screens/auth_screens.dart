import 'package:asistencia_app/core/common/widgets/app_widgets.dart';
import 'package:flutter/material.dart';

import 'login_docente_screen.dart';
import 'login_estudiante_screen.dart';

class BienvenidaScreen extends StatelessWidget {
  const BienvenidaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.school_outlined, size: 72,
                  color: Color(0xFF5C6BC0)),
              const SizedBox(height: 24),
              Text('Control de Asistencia',
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Text('Selecciona cómo deseas ingresar',
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: Colors.grey)),
              const SizedBox(height: 48),
              AppButton(
                texto: 'Soy docente',
                onPressed: () => Navigator.push(context,
                    MaterialPageRoute(
                        builder: (_) => const LoginDocenteScreen())),
              ),
              const SizedBox(height: 12),
              AppButton(
                texto: 'Soy estudiante',
                secundario: true,
                onPressed: () => Navigator.push(context,
                    MaterialPageRoute(
                        builder: (_) => const LoginEstudianteScreen())),
              ),
            ],
          ),
        ),
      ),
    );
  }
}