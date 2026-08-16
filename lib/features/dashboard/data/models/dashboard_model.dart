import 'package:flutter/material.dart';
import '../../domain/entities/dashboard_entity.dart';

class DashboardModel {
  final int todayPatients;
  final int pendingAppointments;
  final int completedToday;
  final int criticalAlerts;
  final List<AppointmentModel> todayAppointments;

  DashboardModel({
    required this.todayPatients,
    required this.pendingAppointments,
    required this.completedToday,
    required this.criticalAlerts,
    required this.todayAppointments,
  });

  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      todayPatients: json['today_patients'] ?? 0,
      pendingAppointments: json['pending_appointments'] ?? 0,
      completedToday: json['completed_today'] ?? 0,
      criticalAlerts: json['critical_alerts'] ?? 0,
      todayAppointments: (json['today_appointments'] as List? ?? [])
          .map((e) => AppointmentModel.fromJson(e))
          .toList(),
    );
  }

  DashboardEntity toEntity() {
    return DashboardEntity(
      todayPatients: todayPatients,
      pendingAppointments: pendingAppointments,
      completedToday: completedToday,
      criticalAlerts: criticalAlerts,
      todayAppointments: todayAppointments.map((e) => e.toEntity()).toList(),
      quickStats: [
        QuickStatEntity(
          title: 'আজকের পেশেন্ট',
          value: todayPatients.toString(),
          icon: Icons.people_alt_rounded,
          color: const Color(0xFF00D4FF),
        ),
        QuickStatEntity(
          title: 'পেন্ডিং',
          value: pendingAppointments.toString(),
          icon: Icons.pending_actions_rounded,
          color: const Color(0xFFFFB347),
        ),
        QuickStatEntity(
          title: 'সম্পন্ন',
          value: completedToday.toString(),
          icon: Icons.check_circle_rounded,
          color: const Color(0xFF00E676),
        ),
        QuickStatEntity(
          title: 'জরুরি',
          value: criticalAlerts.toString(),
          icon: Icons.warning_amber_rounded,
          color: const Color(0xFFFF5252),
        ),
      ],
    );
  }
}

class AppointmentModel {
  final String id;
  final String patientName;
  final String ageGender;
  final String time;
  final String chiefComplaint;
  final String status;
  final String bedOrRoom;
  final String details;        // ← নতুন
  final String reportedBy;     // ← নতুন
  final String patientId;      // ← নতুন

  AppointmentModel({
    required this.id,
    required this.patientName,
    required this.ageGender,
    required this.time,
    required this.chiefComplaint,
    required this.status,
    required this.bedOrRoom,
    required this.details,
    required this.reportedBy,
    required this.patientId,
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    return AppointmentModel(
      id: json['id']?.toString() ?? '',
      patientName: json['patient_name'] ?? '',
      ageGender: json['age_gender'] ?? '',
      time: json['time'] ?? '',
      chiefComplaint: json['chief_complaint'] ?? '',
      status: json['status'] ?? 'pending',
      bedOrRoom: json['bed_or_room'] ?? '',
      details: json['details'] ?? '',
      reportedBy: json['reportedBy'] ?? '',
      patientId: json['patientId'] ?? '',
    );
  }

  AppointmentEntity toEntity() {
    return AppointmentEntity(
      id: id,
      patientName: patientName,
      ageGender: ageGender,
      time: time,
      chiefComplaint: chiefComplaint,
      status: status,
      bedOrRoom: bedOrRoom,
      details: details,
      reportedBy: reportedBy,
      patientId: patientId,
    );
  }
}