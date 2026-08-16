// lib/features/prescription/presentation/widgets/new_prescription_dialog.dart
import 'package:flutter/material.dart';

import '../../../../core/widgets/glass_button.dart';
import '../../../../core/widgets/glass_container.dart';

class NewPrescriptionDialog extends StatefulWidget {
  final Map<String, dynamic>? prescription;
  final Function(Map<String, dynamic>) onSave;

  const NewPrescriptionDialog({
    super.key,
    this.prescription,
    required this.onSave,
  });

  @override
  State<NewPrescriptionDialog> createState() => _NewPrescriptionDialogState();
}

class _NewPrescriptionDialogState extends State<NewPrescriptionDialog> {
  final _formKey = GlobalKey<FormState>();
  final _patientNameController = TextEditingController();
  final _diagnosisController = TextEditingController();
  final _notesController = TextEditingController();
  List<Map<String, String>> _medicines = [];
  final _medicineNameController = TextEditingController();
  final _medicineDoseController = TextEditingController();
  final _medicineFrequencyController = TextEditingController();
  final _medicineDurationController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.prescription != null) {
      _patientNameController.text = widget.prescription!['patientName'] ?? '';
      _diagnosisController.text = widget.prescription!['diagnosis'] ?? '';
      _notesController.text = widget.prescription!['notes'] ?? '';
      _medicines = List<Map<String, String>>.from(
          widget.prescription!['medicines'] ?? []
      );
    }
  }

  @override
  void dispose() {
    _patientNameController.dispose();
    _diagnosisController.dispose();
    _notesController.dispose();
    _medicineNameController.dispose();
    _medicineDoseController.dispose();
    _medicineFrequencyController.dispose();
    _medicineDurationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.all(20),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.prescription != null ? 'Edit Prescription' : 'New Prescription',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(
                      Icons.close,
                      color: Colors.white.withOpacity(0.5),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Patient Name
              TextFormField(
                controller: _patientNameController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Patient Name',
                  labelStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
                  hintText: 'Enter patient name',
                  hintStyle: TextStyle(color: Colors.white.withOpacity(0.2)),
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.05),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: Colors.white.withOpacity(0.08),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: Color(0xFF7C3AED),
                    ),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter patient name';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 12),

              // Diagnosis
              TextFormField(
                controller: _diagnosisController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Diagnosis',
                  labelStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
                  hintText: 'Enter diagnosis',
                  hintStyle: TextStyle(color: Colors.white.withOpacity(0.2)),
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.05),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: Colors.white.withOpacity(0.08),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: Color(0xFF7C3AED),
                    ),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter diagnosis';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 12),

              // Medicines Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Medicines',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  GlassButton(
                    text: 'Add Medicine',
                    onPressed: _showAddMedicineDialog,
                    color: const Color(0xFF14B8A6),
                    icon: Icons.add,
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // Medicine List
              if (_medicines.isEmpty)
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.02),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.05),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      'No medicines added',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.2),
                      ),
                    ),
                  ),
                )
              else
                ..._medicines.map((medicine) => Container(
                  margin: const EdgeInsets.only(bottom: 6),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.02),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.05),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              medicine['name'] ?? '',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              '${medicine['dose']} • ${medicine['frequency']} • ${medicine['duration']}',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.4),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            _medicines.remove(medicine);
                          });
                        },
                        icon: Icon(
                          Icons.delete_outline,
                          color: Colors.red.withOpacity(0.5),
                          size: 18,
                        ),
                      ),
                    ],
                  ),
                )),

              const SizedBox(height: 12),

              // Notes
              TextFormField(
                controller: _notesController,
                style: const TextStyle(color: Colors.white),
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Notes',
                  labelStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
                  hintText: 'Additional notes...',
                  hintStyle: TextStyle(color: Colors.white.withOpacity(0.2)),
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.05),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: Colors.white.withOpacity(0.08),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: Color(0xFF7C3AED),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Save Button
              GlassButton(
                text: widget.prescription != null ? 'Update Prescription' : 'Save Prescription',
                onPressed: _savePrescription,
                color: const Color(0xFF7C3AED),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddMedicineDialog() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: GlassContainer(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Add Medicine',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _medicineNameController,
                style: const TextStyle(color: Colors.white),
                decoration: _inputDecoration('Medicine Name'),
              ),
              const SizedBox(height: 10),

              TextFormField(
                controller: _medicineDoseController,
                style: const TextStyle(color: Colors.white),
                decoration: _inputDecoration('Dose (e.g. 500mg)'),
              ),
              const SizedBox(height: 10),

              TextFormField(
                controller: _medicineFrequencyController,
                style: const TextStyle(color: Colors.white),
                decoration: _inputDecoration('Frequency (e.g. 3 times daily)'),
              ),
              const SizedBox(height: 10),

              TextFormField(
                controller: _medicineDurationController,
                style: const TextStyle(color: Colors.white),
                decoration: _inputDecoration('Duration (e.g. 7 days)'),
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: GlassButton(
                      text: 'Cancel',
                      onPressed: () {
                        Navigator.pop(context);
                        _clearMedicineFields();
                      },
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: GlassButton(
                      text: 'Add',
                      onPressed: () {
                        if (_medicineNameController.text.isNotEmpty) {
                          setState(() {
                            _medicines.add({
                              'name': _medicineNameController.text,
                              'dose': _medicineDoseController.text,
                              'frequency': _medicineFrequencyController.text,
                              'duration': _medicineDurationController.text,
                            });
                          });
                          _clearMedicineFields();
                          Navigator.pop(context);
                        }
                      },
                      color: const Color(0xFF14B8A6),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
      filled: true,
      fillColor: Colors.white.withOpacity(0.05),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(
          color: Colors.white.withOpacity(0.08),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: Color(0xFF7C3AED),
        ),
      ),
    );
  }

  void _clearMedicineFields() {
    _medicineNameController.clear();
    _medicineDoseController.clear();
    _medicineFrequencyController.clear();
    _medicineDurationController.clear();
  }

  void _savePrescription() {
    if (_formKey.currentState!.validate()) {
      final data = {
        'patientName': _patientNameController.text,
        'diagnosis': _diagnosisController.text,
        'medicines': _medicines,
        'notes': _notesController.text,
        'doctorName': 'Dr. Hasan',
        'date': DateTime.now().toString().split(' ')[0],
        'status': 'Active',
      };

      widget.onSave(data);
      Navigator.pop(context);
    }
  }
}