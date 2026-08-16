// lib/features/prescription/presentation/widgets/prescription_card.dart
import 'package:flutter/material.dart';
import '../../../../core/widgets/glass_button.dart';
import '../../../../core/widgets/glass_card.dart';

class PrescriptionCard extends StatelessWidget {
  final Map<String, dynamic> prescription;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final bool isDraft;

  const PrescriptionCard({
    super.key,
    required this.prescription,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
    this.isDraft = false,
  });

  @override
  Widget build(BuildContext context) {
    final status = prescription['status'] ?? 'Active';
    final medicines = prescription['medicines'] as List;
    final medicineNames = medicines.map((m) => m['name']).join(', ');

    return GlassCard(
      margin: const EdgeInsets.only(bottom: 10),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: Colors.white.withOpacity(0.05),
                child: Text(
                  prescription['patientName'][0],
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      prescription['patientName'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      prescription['doctorName'],
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.4),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: status == 'Active'
                      ? Colors.green.withOpacity(0.15)
                      : status == 'Draft'
                      ? Colors.orange.withOpacity(0.15)
                      : Colors.grey.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: status == 'Active'
                        ? Colors.green
                        : status == 'Draft'
                        ? Colors.orange
                        : Colors.grey,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Diagnosis
          Text(
            'Diagnosis: ${prescription['diagnosis']}',
            style: TextStyle(
              color: Colors.white.withOpacity(0.6),
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 6),

          // Medicines
          Text(
            '💊 $medicineNames',
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 13,
            ),
            overflow: TextOverflow.ellipsis,
          ),

          const SizedBox(height: 8),

          // Notes
          if (prescription['notes'] != null)
            Text(
              '📝 ${prescription['notes']}',
              style: TextStyle(
                color: Colors.white.withOpacity(0.4),
                fontSize: 12,
              ),
            ),

          const SizedBox(height: 10),

          // Action Buttons
          Row(
            children: [
              Expanded(
                child: GlassButton(
                  text: 'View',
                  onPressed: onTap,
                  color: const Color(0xFF7C3AED),
                ),
              ),
              const SizedBox(width: 8),
              GlassButton(
                text: isDraft ? 'Edit' : 'Edit',
                onPressed: onEdit,
                color: const Color(0xFF14B8A6),
              ),
              const SizedBox(width: 8),
              GlassButton(
                text: 'Delete',
                onPressed: onDelete,
                color: const Color(0xFFFF5252),
              ),
            ],
          ),
        ],
      ),
    );
  }
}