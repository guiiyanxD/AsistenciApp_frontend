import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state_manager/auth_viewmodel.dart';
import '../../../../core/common/widgets/app_widgets.dart';
class RegistroEstudianteScreen extends StatefulWidget {
  const RegistroEstudianteScreen({super.key});

  @override
  State<RegistroEstudianteScreen> createState() =>
      _RegistroEstudianteScreenState();
}

class _RegistroEstudianteScreenState
    extends State<RegistroEstudianteScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _registrar() async {
    if (!_formKey.currentState!.validate()) return;
    final vm = context.read<AuthViewModel>();
    final ok = await vm.registrarEstudiante(
        _nombreCtrl.text.trim(), _emailCtrl.text.trim(), _passCtrl.text);
    if (!mounted) return;
    if (ok) {
      mostrarSnackbar(context, 'Cuenta creada. ¡Bienvenido/a!');
      Navigator.pop(context);
    } else {
      mostrarSnackbar(context, vm.error ?? 'Error al registrarse', esError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<AuthViewModel>();
    return Scaffold(
      appBar: AppBar(title: const Text('Registro Estudiante')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppTextField(
                label: 'Nombre completo',
                controller: _nombreCtrl,
                prefixIcon: Icons.person_outline,
                validator: (v) =>
                v == null || v.trim().isEmpty ? 'Nombre requerido' : null,
              ),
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
                  texto: 'Crear cuenta',
                  cargando: vm.status == AuthStatus.cargando,
                  onPressed: _registrar),
            ],
          ),
        ),
      ),
    );
  }
}
