import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/medicine.dart';
import '../providers/medicine_provider.dart';

class TakeMedicinePage extends StatelessWidget {
  final Medicine medicine;

  const TakeMedicinePage({super.key, required this.medicine});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tomar medicamento',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Nombre del medicamento
            Text(
              medicine.name,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 24),

            // Información
            _InfoCard(label: 'Dosis', value: medicine.dose),

            const SizedBox(height: 12),

            _InfoCard(label: 'Hora programada', value: medicine.time),

            const SizedBox(height: 12),

            _InfoCard(label: 'Frecuencia', value: medicine.frequency),

            const Spacer(),

            // Botón principal
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 18),
              ),
              onPressed: () async {
                // Marcar medicamento como tomado en el provider
                await context.read<MedicineProvider>().markMedicineAsTaken(
                  medicine.id,
                );

                if (context.mounted) {
                  // Feedback simple
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('✅ Toma registrada correctamente'),
                      backgroundColor: Colors.green,
                    ),
                  );

                  // Volver a Home después de confirmar
                  Navigator.pop(context);
                }
              },
              child: const Text(
                'Confirmar toma',
                style: TextStyle(fontSize: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget auxiliar para info
class _InfoCard extends StatelessWidget {
  final String label;
  final String value;

  const _InfoCard({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Text(
              '$label: ',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            Expanded(child: Text(value, style: const TextStyle(fontSize: 18))),
          ],
        ),
      ),
    );
  }
}
