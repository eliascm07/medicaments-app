import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../../domain/entities/medicine.dart';

class MedicineProvider extends ChangeNotifier {
  List<Medicine> _medicines = [];

  List<Medicine> get medicines => _medicines;

  // Cargar medicamentos desde SharedPreferences
  Future<void> loadMedicines() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? medicinesJson = prefs.getString('medicines');

      if (medicinesJson != null) {
        final List<dynamic> decoded = json.decode(medicinesJson);
        _medicines = decoded.map((item) => Medicine.fromJson(item)).toList();
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error al cargar medicamentos: $e');
    }
  }

  // Guardar medicamentos en SharedPreferences
  Future<void> _saveMedicines() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String encoded = json.encode(
        _medicines.map((medicine) => medicine.toJson()).toList(),
      );
      await prefs.setString('medicines', encoded);
    } catch (e) {
      debugPrint('Error al guardar medicamentos: $e');
    }
  }

  // Agregar medicamento
  Future<void> addMedicine(Medicine medicine) async {
    _medicines.add(medicine);
    notifyListeners();
    await _saveMedicines();
  }

  // Marcar medicamento como tomado/no tomado
  Future<void> toggleMedicineTaken(String medicineId) async {
    final index = _medicines.indexWhere((m) => m.id == medicineId);
    if (index != -1) {
      _medicines[index].taken = !_medicines[index].taken;
      notifyListeners();
      await _saveMedicines();
    }
  }

  // Marcar medicamento como tomado
  Future<void> markMedicineAsTaken(String medicineId) async {
    final index = _medicines.indexWhere((m) => m.id == medicineId);
    if (index != -1) {
      _medicines[index].taken = true;
      notifyListeners();
      await _saveMedicines();
    }
  }

  // Eliminar medicamento
  Future<void> deleteMedicine(String medicineId) async {
    _medicines.removeWhere((m) => m.id == medicineId);
    notifyListeners();
    await _saveMedicines();
  }

  // Obtener medicamentos del día
  List<Medicine> get todayMedicines {
    // Por ahora devuelve todos, pero se puede filtrar por fecha
    return _medicines;
  }
}
