import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../../core/common/widgets/app_widgets.dart';
import '../state_manager/inscripcion_provider.dart';
class UnirseSheet extends StatefulWidget {
  const UnirseSheet();

  @override
  State<UnirseSheet> createState() => _UnirseSheetState();
}

class _UnirseSheetState extends State<UnirseSheet> {
  final _formKey = GlobalKey<FormState>();
  final _codigoCtrl = TextEditingController();

  @override
  void dispose() {
    _codigoCtrl.dispose();
    super.dispose();
  }

  Future<void> _unirse() async {
    if (!_formKey.currentState!.validate()) return;

    final provider = context.read<InscripcionProvider>();
    final ok = await provider.unirseConCodigo(_codigoCtrl.text.trim());

    if (!mounted) return;

    if (ok) {
      Navigator.pop(context);
      mostrarSnackbar(
        context,
        '¡Te uniste a ${provider.ultimaInscripcion?.grupoNombre ?? 'el grupo'}!',
      );
    } else {
      mostrarSnackbar(context, provider.error ?? 'Error al unirse', esError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<InscripcionProvider>();

    return Padding(
      padding: EdgeInsets.fromLTRB(
        24, 24, 24,
        MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Unirse a un grupo',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            Text(
              'Ingresa el código de invitación que te compartió tu docente.',
              style: TextStyle(fontSize: 13, color: Colors.grey[600]),
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _codigoCtrl,
              textCapitalization: TextCapitalization.characters,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[A-Z0-9a-z]')),
                LengthLimitingTextInputFormatter(12),
              ],
              decoration: InputDecoration(
                labelText: 'Código de invitación',
                hintText: 'Ej: ABC12345',
                prefixIcon: const Icon(Icons.vpn_key_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
              ),
              style: const TextStyle(
                letterSpacing: 3,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'Ingresa el código';
                if (v.trim().length < 6) return 'El código debe tener al menos 6 caracteres';
                return null;
              },
            ),
            const SizedBox(height: 20),
            AppButton(
              texto: 'Unirme al grupo',
              cargando: provider.cargando,
              onPressed: _unirse,
            ),
          ],
        ),
      ),
    );
  }
}