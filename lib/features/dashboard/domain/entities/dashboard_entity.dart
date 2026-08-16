import 'package:flutter/material.dart';

class DashboardEntity {
  final int todayPatients;
  final int pendingAppointments;
  final int completedToday;
  final int criticalAlerts;
  final List<AppointmentEntity> todayAppointments;
  final List<QuickStatEntity> quickStats;

  const DashboardEntity({
    required this.todayPatients,
    required this.pendingAppointments,
    required this.completedToday,
    required this.criticalAlerts,
    required this.todayAppointments,
    required this.quickStats,
  });
}

class AppointmentEntity {
  final String id;
  final String patientName;
  final String ageGender;
  final String time;
  final String chiefComplaint;
  final String status;
  final String bedOrRoom;
  final String details;        // ← নতুন
  final String reportedBy;     // ← নতুন
  final String patientId;

  const AppointmentEntity({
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
}

class QuickStatEntity {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const QuickStatEntity({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });
}