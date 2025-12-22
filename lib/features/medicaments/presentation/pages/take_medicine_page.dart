import 'package:flutter/material.dart';

class TakeMedicinePage extends StatelessWidget {
  final String medicineName;
  final String dose;
  final String scheduledTime;

  const TakeMedicinePage({
    super.key,
    required this.medicineName,
    required this.dose,
    required this.scheduledTime,
  });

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
              medicineName,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 24),

            // Información
            _InfoCard(
              label: 'Dosis',
              value: dose,
            ),

            const SizedBox(height: 12),

            _InfoCard(
              label: 'Hora programada',
              value: scheduledTime,
            ),

            const Spacer(),

            // Botón principal
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 18),
              ),
              onPressed: () {
                // Feedback simple (MVP)
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('✅ Toma registrada correctamente'),
                  ),
                );

                // Volver a Home después de confirmar
                
                Navigator.pop(context);
                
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

  const _InfoCard({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Text(
              '$label: ',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            Expanded(
              child: Text(
                value,
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
