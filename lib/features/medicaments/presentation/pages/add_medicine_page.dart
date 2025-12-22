import 'package:flutter/material.dart';
import '../../domain/entities/medicine.dart';

class AddMedicinePage extends StatefulWidget {
  const AddMedicinePage({super.key});

  @override
  State<AddMedicinePage> createState() => _AddMedicinePageState();
}

class _AddMedicinePageState extends State<AddMedicinePage> {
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Nombre
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Nombre del medicamento',
              ),
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 16),

            // Dosis
            TextField(
              controller: _doseController,
              decoration: const InputDecoration(
                labelText: 'Dosis (ej. 500 mg)',
              ),
              style: const TextStyle(fontSize: 18),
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
              value: frequency,
              items: const [
                DropdownMenuItem(
                  value: 'Diario',
                  child: Text('Diario'),
                ),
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
              decoration: const InputDecoration(
                labelText: 'Frecuencia',
              ),
            ),

            const SizedBox(height: 32),

            // Guardar
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 18),
              ),
              onPressed: () {

                // MVP: solo feedback
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('💊 Medicamento agregado (mock)'),
                  ),
                );
                
                Navigator.pop(
                  context,
                  Medicine(
                    name: _nameController.text,
                    dose: _doseController.text,
                    time: selectedTime!.format(context),
                  ),
                );

                // Navigator.pop(context);
              },
              child: const Text(
                'Guardar medicamento',
                style: TextStyle(fontSize: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
