import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/medicine.dart';
import '../providers/medicine_provider.dart';

class AddMedicinePage extends StatefulWidget {
  const AddMedicinePage({super.key});

  @override
  State<AddMedicinePage> createState() => _AddMedicinePageState();
}

class _AddMedicinePageState extends State<AddMedicinePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _doseController = TextEditingController();

  TimeOfDay? selectedTime;
  String frequency = 'Diario';

  @override
  void dispose() {
    _nameController.dispose();
    _doseController.dispose();
    super.dispose();
  }

  Future<void> _pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time != null) {
      setState(() {
        selectedTime = time;
      });
    }
  }

  Future<void> _saveMedicine() async {
    // Validar formulario
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Validar que se haya seleccionado una hora
    if (selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('⚠️ Por favor selecciona una hora'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    // Crear nuevo medicamento con ID único
    final newMedicine = Medicine(
      id: const Uuid().v4(),
      name: _nameController.text.trim(),
      dose: _doseController.text.trim(),
      time: selectedTime!.format(context),
      frequency: frequency,
      createdAt: DateTime.now(),
      taken: false,
    );

    // Guardar en el provider
    await context.read<MedicineProvider>().addMedicine(newMedicine);

    // Verificar que el widget está montado antes de usar context
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('💊 Medicamento agregado correctamente'),
        backgroundColor: Colors.green,
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Agregar medicamento',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Nombre
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nombre del medicamento',
                ),
                style: const TextStyle(fontSize: 18),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Por favor ingresa el nombre del medicamento';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // Dosis
              TextFormField(
                controller: _doseController,
                decoration: const InputDecoration(
                  labelText: 'Dosis (ej. 500 mg)',
                ),
                style: const TextStyle(fontSize: 18),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Por favor ingresa la dosis';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // Hora
              ElevatedButton(
                onPressed: _pickTime,
                child: Text(
                  selectedTime == null
                      ? 'Seleccionar hora'
                      : 'Hora: ${selectedTime!.format(context)}',
                  style: const TextStyle(fontSize: 18),
                ),
              ),

              const SizedBox(height: 16),

              // Frecuencia
              DropdownButtonFormField<String>(
                initialValue: frequency,
                items: const [
                  DropdownMenuItem(value: 'Diario', child: Text('Diario')),
                  DropdownMenuItem(
                    value: 'Cada 8 horas',
                    child: Text('Cada 8 horas'),
                  ),
                  DropdownMenuItem(
                    value: 'Cada 12 horas',
                    child: Text('Cada 12 horas'),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    frequency = value!;
                  });
                },
                decoration: const InputDecoration(labelText: 'Frecuencia'),
              ),

              const SizedBox(height: 32),

              // Guardar
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 18),
                ),
                onPressed: _saveMedicine,
                child: const Text(
                  'Guardar medicamento',
                  style: TextStyle(fontSize: 20),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
