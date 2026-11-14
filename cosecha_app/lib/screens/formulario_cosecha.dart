import 'package:flutter/material.dart';
import '../models/cosecha.dart';

class FormularioCosecha extends StatefulWidget {
  final String codigo;

  const FormularioCosecha({super.key, required this.codigo});

  @override
  State<FormularioCosecha> createState() => _FormularioCosechaState();
}

class _FormularioCosechaState extends State<FormularioCosecha> {
  final _formKey = GlobalKey<FormState>();
  final _fincaCtrl = TextEditingController();
  final _cultivoCtrl = TextEditingController();
  final _kgCtrl = TextEditingController();

  @override
  void dispose() {
    // Liberar lo que se creó al abrir la pantalla
    _fincaCtrl.dispose();
    _cultivoCtrl.dispose();
    _kgCtrl.dispose();
    super.dispose();
  }

  void _guardar() {
    if (_formKey.currentState!.validate()) {
      final nueva = Cosecha(
        codigo: widget.codigo,
        finca: _fincaCtrl.text.trim(),
        cultivo: _cultivoCtrl.text.trim(),
        kilogramos: double.parse(_kgCtrl.text.replaceAll(',', '.')),
      );
      Navigator.pop(context, nueva); // regresa con el dato
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Nueva cosecha ${widget.codigo}')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _fincaCtrl,
                decoration: const InputDecoration(labelText: 'Finca'),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Ingrese la finca';
                  return null;
                },
              ),
              TextFormField(
                controller: _cultivoCtrl,
                decoration: const InputDecoration(labelText: 'Cultivo'),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Ingrese el cultivo';
                  return null;
                },
              ),
              TextFormField(
                controller: _kgCtrl,
                decoration: const InputDecoration(labelText: 'Kilogramos'),
                keyboardType: TextInputType.number,
                validator: (v) {
                  final kg = double.tryParse((v ?? '').replaceAll(',', '.'));
                  if (kg == null) return 'Ingrese un número';
                  if (kg < 0) return 'No puede ser negativo';
                  return null; // válido
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _guardar,
                child: const Text('Guardar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}