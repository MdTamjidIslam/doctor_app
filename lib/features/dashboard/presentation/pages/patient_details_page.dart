// lib/features/dashboard/presentation/pages/patient_details_page.dart
// Complete Premium Glass Design - English Version - Fixed

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/widgets/glass_button.dart';
import '../../../../core/widgets/glass_container.dart';
import '../providers/dashboard_provider.dart';
import '../../domain/entities/dashboard_entity.dart';

class PatientDetailsPage extends StatefulWidget {
  final AppointmentEntity patient;

  const PatientDetailsPage({super.key, required this.patient});

  @override
  State<PatientDetailsPage> createState() => _PatientDetailsPageState();
}

class _PatientDetailsPageState extends State<PatientDetailsPage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final patient = widget.patient;
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0B1426),
              Color(0xFF12253D),
              Color(0xFF0F1C2E),
            ],
          ),
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: Column(
                children: [
                  _buildAppBar(patient, screenWidth),
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
                      child: Column(
                        children: [
                          SizedBox(height: screenHeight * 0.01),
                          _buildProfileHeader(patient, screenWidth),
                          SizedBox(height: screenHeight * 0.015),
                          _buildStatsRow(patient, screenWidth),
                          SizedBox(height: screenHeight * 0.015),
                          _buildInfoCard(patient, screenWidth),
                          SizedBox(height: screenHeight * 0.015),
                          _buildVitalSigns(screenWidth),
                          SizedBox(height: screenHeight * 0.015),
                          _buildMedicalHistory(screenWidth),
                          SizedBox(height: screenHeight * 0.015),
                          _buildTreatmentPlan(screenWidth),
                          SizedBox(height: screenHeight * 0.015),
                          _buildDoctorNotes(patient, screenWidth),
                          SizedBox(height: screenHeight * 0.015),
                          _buildActionButtons(context, patient, screenWidth),
                          SizedBox(height: screenHeight * 0.025),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ========== App Bar ==========
  Widget _buildAppBar(AppointmentEntity patient, double screenWidth) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        screenWidth * 0.04,
        12,
        screenWidth * 0.04,
        8,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(11),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                child: Container(
                  padding: EdgeInsets.all(screenWidth * 0.025),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.07),
                    borderRadius: BorderRadius.circular(11),
                    border: Border.all(color: Colors.white.withOpacity(0.1)),
                  ),
                  child: Icon(
                    Icons.arrow_back_ios_new,
                    color: Colors.white,
                    size: screenWidth * 0.04,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: screenWidth * 0.025),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Patient Details',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: screenWidth * 0.04,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Complete Medical Information',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.45),
                    fontSize: screenWidth * 0.025,
                  ),
                ),
              ],
            ),
          ),
          Flexible(
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.025,
                vertical: screenWidth * 0.012,
              ),
              decoration: BoxDecoration(
                color: _getStatusColor(patient.status).withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: _getStatusColor(patient.status).withOpacity(0.3),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: _getStatusColor(patient.status),
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: screenWidth * 0.015),
                  Text(
                    _getStatusText(patient.status),
                    style: TextStyle(
                      color: _getStatusColor(patient.status),
                      fontSize: screenWidth * 0.022,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ========== Profile Header ==========
  Widget _buildProfileHeader(AppointmentEntity patient, double screenWidth) {
    return GlassContainer(
      padding: EdgeInsets.all(screenWidth * 0.04),
      borderRadius: 20,
      child: Row(
        children: [
          Container(
            width: screenWidth * 0.16,
            height: screenWidth * 0.16,
            decoration: BoxDecoration(
              gradient: patient.status == 'critical'
                  ? const LinearGradient(
                colors: [Color(0xFFFF5252), Color(0xFFD32F2F)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
                  : const LinearGradient(
                colors: [Color(0xFF00E5FF), Color(0xFF7C3AED)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: patient.status == 'critical'
                      ? const Color(0xFFFF5252).withOpacity(0.4)
                      : const Color(0xFF00E5FF).withOpacity(0.3),
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: Center(
              child: Text(
                patient.patientName[0].toUpperCase(),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: screenWidth * 0.065,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SizedBox(width: screenWidth * 0.035),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  patient.patientName,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: screenWidth * 0.045,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: screenWidth * 0.006),
                Row(
                  children: [
                    Icon(
                      Icons.badge_rounded,
                      color: Colors.white.withOpacity(0.4),
                      size: screenWidth * 0.03,
                    ),
                    SizedBox(width: screenWidth * 0.015),
                    Expanded(
                      child: Text(
                        'ID: ${patient.patientId ?? 'P-1024'}',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.4),
                          fontSize: screenWidth * 0.026,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: screenWidth * 0.004),
                Row(
                  children: [
                    Icon(
                      Icons.access_time_rounded,
                      color: Colors.white.withOpacity(0.4),
                      size: screenWidth * 0.03,
                    ),
                    SizedBox(width: screenWidth * 0.015),
                    Expanded(
                      child: Text(
                        patient.time,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.5),
                          fontSize: screenWidth * 0.028,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: screenWidth * 0.004),
                Row(
                  children: [
                    Icon(
                      Icons.location_on_rounded,
                      color: Colors.white.withOpacity(0.3),
                      size: screenWidth * 0.025,
                    ),
                    SizedBox(width: screenWidth * 0.015),
                    Expanded(
                      child: Text(
                        patient.bedOrRoom,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.3),
                          fontSize: screenWidth * 0.024,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ========== Stats Row ==========
  Widget _buildStatsRow(AppointmentEntity patient, double screenWidth) {
    final stats = [
      {'label': 'Age', 'value': patient.ageGender.split('•')[0].trim()},
      {'label': 'Gender', 'value': patient.ageGender.contains('Male') ? 'Male' : 'Female'},
      {'label': 'Ward', 'value': patient.bedOrRoom.split('/')[0].trim()},
      {'label': 'Bed', 'value': patient.bedOrRoom.contains('Bed') ? patient.bedOrRoom.split('/')[1].trim() : '—'},
    ];

    return GlassContainer(
      padding: EdgeInsets.symmetric(vertical: screenWidth * 0.03),
      borderRadius: 16,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: stats.map((stat) {
          return Expanded(
            child: Column(
              children: [
                Text(
                  stat['value'] as String,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: screenWidth * 0.035,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  stat['label'] as String,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.35),
                    fontSize: screenWidth * 0.022,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  // ========== Info Card ==========
  Widget _buildInfoCard(AppointmentEntity patient, double screenWidth) {
    return GlassContainer(
      padding: EdgeInsets.all(screenWidth * 0.04),
      borderRadius: 20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 3,
                height: 16,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF00E5FF), Color(0xFF7C3AED)],
                  ),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              SizedBox(width: screenWidth * 0.02),
              Text(
                'Patient Information',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: screenWidth * 0.038,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: screenWidth * 0.025),
          _infoRow('Patient ID', patient.patientId ?? 'P-1024', screenWidth, Icons.badge_rounded, patient),
          _infoRow('Chief Complaint', patient.chiefComplaint, screenWidth, Icons.medical_services_rounded, patient),
          _infoRow('Status', _getStatusText(patient.status), screenWidth, Icons.circle_rounded, patient),
          _infoRow('Time', patient.time, screenWidth, Icons.access_time_rounded, patient),
          _infoRow('Room/Bed', patient.bedOrRoom, screenWidth, Icons.location_on_rounded, patient),
          _infoRow('Reported By', patient.reportedBy ?? 'Nurse Ayesha', screenWidth, Icons.person_rounded, patient),
        ],
      ),
    );
  }

  // ========== Info Row ==========
  Widget _infoRow(String label, String value, double screenWidth, IconData icon, AppointmentEntity patient) {
    bool isLongText = label == 'Chief Complaint';
    return Container(
      padding: EdgeInsets.symmetric(vertical: screenWidth * 0.012),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.white.withOpacity(0.04),
            width: 0.5,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: Colors.white.withOpacity(0.3),
            size: screenWidth * 0.032,
          ),
          SizedBox(width: screenWidth * 0.02),
          SizedBox(
            width: screenWidth * 0.22,
            child: Text(
              label,
              style: TextStyle(
                color: Colors.white.withOpacity(0.4),
                fontSize: screenWidth * 0.028,
                fontWeight: FontWeight.w500,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Expanded(
            child: isLongText
                ? Text(
              value,
              style: TextStyle(
                color: patient.status == 'critical' ? const Color(0xFFFF5252) : Colors.white,
                fontSize: screenWidth * 0.028,
                fontWeight: patient.status == 'critical' ? FontWeight.w600 : FontWeight.w500,
              ),
              softWrap: true,
              overflow: TextOverflow.visible,
            )
                : Text(
              value,
              style: TextStyle(
                color: Colors.white,
                fontSize: screenWidth * 0.028,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.right,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  // ========== Vital Signs ==========
  Widget _buildVitalSigns(double screenWidth) {
    final vitals = [
      {'label': 'Heart Rate', 'value': '72', 'unit': 'bpm',
        'icon': Icons.favorite, 'color': const Color(0xFFFF5252)},
      {'label': 'Blood Pressure', 'value': '120/80', 'unit': 'mmHg',
        'icon': Icons.bloodtype, 'color': const Color(0xFF00E5FF)},
      {'label': 'Temperature', 'value': '98.6', 'unit': '°F',
        'icon': Icons.thermostat, 'color': const Color(0xFFFFB74D)},
      {'label': 'Oxygen', 'value': '82', 'unit': '%',
        'icon': Icons.air, 'color': const Color(0xFFFF5252)},
    ];

    return GlassContainer(
      padding: EdgeInsets.all(screenWidth * 0.04),
      borderRadius: 20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 3,
                height: 16,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF00E5FF), Color(0xFF7C3AED)],
                  ),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              SizedBox(width: screenWidth * 0.02),
              Text(
                'Vital Signs',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: screenWidth * 0.038,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              Container(
                padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.02, vertical: screenWidth * 0.008),
                decoration: BoxDecoration(
                  color: const Color(0xFFFF5252).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '⚠️ Critical',
                  style: TextStyle(
                    color: const Color(0xFFFF5252),
                    fontSize: screenWidth * 0.02,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: screenWidth * 0.02),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1.3,
              crossAxisSpacing: screenWidth * 0.02,
              mainAxisSpacing: screenWidth * 0.02,
            ),
            itemCount: vitals.length,
            itemBuilder: (context, index) {
              final vital = vitals[index];
              return Container(
                padding: EdgeInsets.all(screenWidth * 0.025),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      (vital['color'] as Color).withOpacity(0.12),
                      (vital['color'] as Color).withOpacity(0.02),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: (vital['color'] as Color).withOpacity(0.12),
                    width: 0.8,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.all(screenWidth * 0.015),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            (vital['color'] as Color).withOpacity(0.15),
                            (vital['color'] as Color).withOpacity(0.04),
                          ],
                        ),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        vital['icon'] as IconData,
                        color: vital['color'] as Color,
                        size: screenWidth * 0.04,
                      ),
                    ),
                    SizedBox(height: screenWidth * 0.008),
                    Text(
                      vital['value'] as String,
                      style: TextStyle(
                        color: vital['color'] as Color,
                        fontSize: screenWidth * 0.04,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${vital['unit']}',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.3),
                        fontSize: screenWidth * 0.02,
                      ),
                    ),
                    Text(
                      vital['label'] as String,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.4),
                        fontSize: screenWidth * 0.022,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // ========== Medical History ==========
  Widget _buildMedicalHistory(double screenWidth) {
    final history = [
      {'year': '2019', 'disease': 'Hypertension'},
      {'year': '2020', 'disease': 'Diabetes Type 2'},
      {'year': '2021', 'disease': 'Allergy: Penicillin'},
      {'year': '2018', 'disease': 'Appendectomy Surgery'},
    ];

    return GlassContainer(
      padding: EdgeInsets.all(screenWidth * 0.04),
      borderRadius: 20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 3,
                height: 16,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF00E5FF), Color(0xFF7C3AED)],
                  ),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              SizedBox(width: screenWidth * 0.02),
              Text(
                'Medical History',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: screenWidth * 0.038,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: screenWidth * 0.02),
          ...history.map((item) => Container(
            padding: EdgeInsets.symmetric(
              vertical: screenWidth * 0.012,
              horizontal: screenWidth * 0.025,
            ),
            margin: EdgeInsets.only(bottom: screenWidth * 0.01),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withOpacity(0.04),
                  Colors.white.withOpacity(0.01),
                ],
              ),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: Colors.white.withOpacity(0.04),
                width: 0.5,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.025,
                    vertical: screenWidth * 0.008,
                  ),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF00E5FF), Color(0xFF7C3AED)],
                    ),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    item['year'] as String,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: screenWidth * 0.02,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(width: screenWidth * 0.02),
                Expanded(
                  child: Text(
                    item['disease'] as String,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: screenWidth * 0.028,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }

  // ========== Treatment Plan ==========
  Widget _buildTreatmentPlan(double screenWidth) {
    final treatments = [
      {'med': 'Paracetamol', 'dose': '500mg', 'freq': '3 times daily', 'duration': '5 days'},
      {'med': 'Amoxicillin', 'dose': '250mg', 'freq': '2 times daily', 'duration': '7 days'},
      {'med': 'Oxygen Therapy', 'dose': '—', 'freq': 'Emergency', 'duration': '—'},
      {'med': 'Follow-up', 'dose': '—', 'freq': 'After 24 hours', 'duration': '—'},
    ];

    return GlassContainer(
      padding: EdgeInsets.all(screenWidth * 0.04),
      borderRadius: 20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 3,
                height: 16,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF00E5FF), Color(0xFF7C3AED)],
                  ),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              SizedBox(width: screenWidth * 0.02),
              Text(
                'Treatment Plan',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: screenWidth * 0.038,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: screenWidth * 0.02),
          ...treatments.map((item) => Container(
            padding: EdgeInsets.symmetric(
              vertical: screenWidth * 0.015,
              horizontal: screenWidth * 0.025,
            ),
            margin: EdgeInsets.only(bottom: screenWidth * 0.01),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  const Color(0xFF00E5FF).withOpacity(0.06),
                  const Color(0xFF00E5FF).withOpacity(0.01),
                ],
              ),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: const Color(0xFF00E5FF).withOpacity(0.06),
                width: 0.5,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(screenWidth * 0.015),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF00E5FF), Color(0xFF00B4D8)],
                    ),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Icon(
                    Icons.medication_rounded,
                    color: Colors.white,
                    size: screenWidth * 0.03,
                  ),
                ),
                SizedBox(width: screenWidth * 0.02),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['med'] as String,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: screenWidth * 0.028,
                          fontWeight: FontWeight.w600,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        '${item['dose']} • ${item['freq']} ${item['duration'] != '—' ? '• ${item['duration']}' : ''}',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.4),
                          fontSize: screenWidth * 0.022,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }

  // ========== Doctor Notes ==========
  Widget _buildDoctorNotes(AppointmentEntity patient, double screenWidth) {
    return GlassContainer(
      padding: EdgeInsets.all(screenWidth * 0.04),
      borderRadius: 20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 3,
                height: 16,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFF5252), Color(0xFFD32F2F)],
                  ),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              SizedBox(width: screenWidth * 0.02),
              Text(
                '📋 Doctor\'s Notes',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: screenWidth * 0.038,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: screenWidth * 0.02),
          Container(
            padding: EdgeInsets.all(screenWidth * 0.03),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  const Color(0xFFFF5252).withOpacity(0.06),
                  const Color(0xFFFF5252).withOpacity(0.01),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: const Color(0xFFFF5252).withOpacity(0.08),
                width: 0.5,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.warning_amber_rounded,
                      color: const Color(0xFFFF5252),
                      size: screenWidth * 0.04,
                    ),
                    SizedBox(width: screenWidth * 0.015),
                    Text(
                      'Emergency Note',
                      style: TextStyle(
                        color: const Color(0xFFFF5252),
                        fontSize: screenWidth * 0.03,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: screenWidth * 0.01),
                Text(
                  patient.details ?? 'Patient oxygen level dropped suddenly. Current SpO2: 82%. BP: 90/60. Heart rate elevated. Immediate oxygen support recommended.',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.85),
                    fontSize: screenWidth * 0.03,
                    height: 1.5,
                  ),
                  softWrap: true,
                ),
                SizedBox(height: screenWidth * 0.015),
                Row(
                  children: [
                    Icon(
                      Icons.person_outline_rounded,
                      color: Colors.white.withOpacity(0.3),
                      size: screenWidth * 0.025,
                    ),
                    SizedBox(width: screenWidth * 0.01),
                    Text(
                      'Reported By: ${patient.reportedBy ?? 'Nurse Ayesha'}',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.3),
                        fontSize: screenWidth * 0.022,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ========== Action Buttons ==========
  Widget _buildActionButtons(BuildContext context, AppointmentEntity patient, double screenWidth) {
    return Row(
      children: [
        Expanded(
          child: GlassButton(
            text: '📩 Message',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Message sent to ${patient.patientName}'),
                  backgroundColor: const Color(0xFF69F0AE),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              );
            },
            color: const Color(0xFF00E5FF),
          ),
        ),
        SizedBox(width: screenWidth * 0.02),
        Expanded(
          child: GlassButton(
            text: '💊 Prescribe',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                 SnackBar(
                  content: Text('Opening prescription...'),
                  backgroundColor: Color(0xFF7C3AED),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              );
            },
            color: const Color(0xFF7C3AED),
          ),
        ),
      ],
    );
  }

  // ========== Status Color ==========
  Color _getStatusColor(String status) {
    switch (status) {
      case 'in_progress':
        return const Color(0xFF40C4FF);
      case 'completed':
        return const Color(0xFF69F0AE);
      case 'critical':
        return const Color(0xFFFF5252);
      default:
        return const Color(0xFFFFB74D);
    }
  }

  // ========== Status Text ==========
  String _getStatusText(String status) {
    switch (status) {
      case 'in_progress':
        return 'In Progress';
      case 'completed':
        return 'Completed';
      case 'critical':
        return 'Critical';
      default:
        return 'pending';
    }
  }
}