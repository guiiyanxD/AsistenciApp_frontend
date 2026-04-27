import 'package:asistencia_app/features/auth/presentation/screens/registro_estudiante_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../estudiante/presentaition/screen/dashboard_screen.dart';
import '../state_manager/auth_viewmodel.dart';
import '../../../../core/common/widgets/app_widgets.dart';
class LoginEstudianteScreen extends StatefulWidget {
  const LoginEstudianteScreen({super.key});

  @override
  State<LoginEstudianteScreen> createState() => _LoginEstudianteScreenState();
}

class _LoginEstudianteScreenState extends State<LoginEstudianteScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    final vm = context.read<AuthViewModel>();
    final ok = await vm.loginEstudiante(_emailCtrl.text.trim(), _passCtrl.text);
    if (!mounted) return;
    if (ok) {
      mostrarSnackbar(context, 'Bienvenido/a');
      Navigator.push(context,
          MaterialPageRoute(
              builder: (_) => const DashboardEstudianteScreen()));
    } else {
      mostrarSnackbar(context, vm.error ?? 'Error al iniciar sesión',
          esError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<AuthViewModel>();
    return Scaffold(
      appBar: AppBar(title: const Text('Acceso Estudiante')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 16),
              AppTextField(
                label: 'Correo electrónico',
                controller: _emailCtrl,
                tipo: TextInputType.emailAddress,
                prefixIcon: Icons.email_outlined,
                validator: (v) =>
                v == null || !v.contains('@') ? 'Email inválido' : null,
              ),
              const SizedBox(height: 16),
              AppTextField(
                label: 'Contraseña',
                controller: _passCtrl,
                obscure: true,
                prefixIcon: Icons.lock_outline,
                validator: (v) => v == null || v.length < 8
                    ? 'Mínimo 8 caracteres'
                    : null,
              ),
              const SizedBox(height: 28),
              AppButton(
                  texto: 'Iniciar sesión',
                  cargando: vm.status == AuthStatus.cargando,
                  onPressed: _login),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () => Navigator.push(context,
                    MaterialPageRoute(
                        builder: (_) => const RegistroEstudianteScreen())),
                child: const Text('¿No tienes cuenta? Regístrate'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
