import 'package:flutter/material.dart';
import 'take_medicine_page.dart';
import 'add_medicine_page.dart';
import '../../domain/entities/medicine.dart';


class PatientHomePage extends StatefulWidget {
  const PatientHomePage({super.key});

  @override
  State<PatientHomePage> createState() => _PatientHomePageState();
}

class _PatientHomePageState extends State<PatientHomePage> {
  @override
  Widget build(BuildContext context) {
    // Datos mockeados (MVP)
    final List<Medicine> medicines = [
      Medicine(
        name: 'Paracetamol',
        dose: '500 mg',
        time: '08:00 AM',
      ),
      Medicine(
        name: 'Losartán',
        dose: '50 mg',
        time: '12:00 PM',
      ),
      Medicine(
        name: 'Atorvastatina',
        dose: '20 mg',
        time: '08:00 PM',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Mis medicamentos de hoy',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),

            // Lista de medicamentos
            Expanded(
              child: ListView.builder(
                itemCount: medicines.length,
                itemBuilder: (context, index) {
                  final medicine = medicines[index];

                  return Card(
                    elevation: 3,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    // color: Theme.of(context).colorScheme.surfaceContainerHigh,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Info medicamento
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                medicine.name,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Hora: ${medicine.time}',
                                style: const TextStyle(fontSize: 20),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Estado: ${medicine.taken? "Tomado" : "Pendiente"}',
                                style: TextStyle(
                                  fontSize: 20,
                                  color: medicine.taken
                                      ? Colors.green
                                      : Colors.red,
                                ),
                              ),
                            ],
                          ),

                          // Botón tomar medicamento
                          ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => TakeMedicinePage(
                                    medicineName: medicine.name,
                                    dose: medicine.dose,
                                    scheduledTime: medicine.time,
                                  ),
                                ),
                              );
                            },
                            child: const Text('Tomar', style: TextStyle(fontSize: 20)),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      // Botón flotante: Agregar medicamento
      floatingActionButton: FloatingActionButton.extended(
        /* onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddMedicinePage(),
            ),
          );
        }, */

        onPressed: () async {
          final newMedicine = await Navigator.push<Medicine>(
            context,
            MaterialPageRoute(
              builder: (_) => const AddMedicinePage(),
            ),
          );

          if (newMedicine != null) {
            setState(() {
              medicines.add(newMedicine);
            });
          }
        },
        label: const Text('Agregar medicamento'),
        icon: const Icon(Icons.add),
      ),
    );
  }
}
