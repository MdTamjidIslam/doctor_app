import '../models/dashboard_model.dart';
import '../../domain/entities/dashboard_entity.dart';
import '../../../../core/network/api_client.dart';

class DashboardRepository {
  final ApiClient apiClient;

  DashboardRepository({required this.apiClient});

  Future<DashboardEntity> getDashboardData() async {
    // পরে API কল করবেন
    await Future.delayed(const Duration(milliseconds: 700));

    final demo = {
      "today_patients": 10,
      "pending_appointments": 3,
      "completed_today": 3,
      "critical_alerts": 3,
      "today_appointments": [
        // ========== CRITICAL (3টা) ==========
        {
          "id": "1",
          "patient_name": "Rahim Uddin",
          "age_gender": "45Y • Male",
          "time": "09:30 AM",
          "chief_complaint": "Critical: Low Oxygen Saturation (82%)kfjsdkfleirsdersfdseaer asersf",
          "status": "critical",
          "bed_or_room": "Ward-3 / Bed-12",
          "details": "Patient oxygen level dropped suddenly. Current SpO2: 82%. BP: 90/60. Heart rate elevated. Immediate oxygen support recommended.",
          "reportedBy": "Nurse Ayesha",
          "patientId": "P-1024"
        },
        {
          "id": "2",
          "patient_name": "Fatema Begum",
          "age_gender": "32Y • Female",
          "time": "10:15 AM",
          "chief_complaint": "Critical Lab: High Creatinine",
          "status": "critical",
          "bed_or_room": "OPD-2",
          "details": "Creatinine level is 4.8 mg/dL (very high). Possible acute kidney injury. Urgent nephrology consultation advised.",
          "reportedBy": "Lab Technician",
          "patientId": "P-1087"
        },
        {
          "id": "3",
          "patient_name": "Karim Mia",
          "age_gender": "58Y • Male",
          "time": "11:00 AM",
          "chief_complaint": "Abnormal ECG Detected",
          "status": "critical",
          "bed_or_room": "CCU / Bed-04",
          "details": "ECG shows irregular rhythm. Possible atrial fibrillation. Patient is conscious. Continuous monitoring ongoing.",
          "reportedBy": "Dr. On Duty",
          "patientId": "P-1102"
        },

        // ========== IN PROGRESS ==========
        {
          "id": "4",
          "patient_name": "Rina Akter",
          "age_gender": "29Y • Female",
          "time": "10:00 AM",
          "chief_complaint": "Migraine",
          "status": "in_progress",
          "bed_or_room": "OPD-4",
          "details": "Severe headache with nausea. History of migraine. Painkillers given, under observation.",
          "reportedBy": "Nurse Rahima",
          "patientId": "P-1120"
        },

        // ========== WAITING (Pending) ==========
        {
          "id": "5",
          "patient_name": "Salma Akter",
          "age_gender": "27Y • Female",
          "time": "11:45 AM",
          "chief_complaint": "Pregnancy checkup",
          "status": "pending",
          "bed_or_room": "Gynae OPD",
          "details": "Routine antenatal checkup. 28 weeks pregnant. No complications reported.",
          "reportedBy": "Reception",
          "patientId": "P-1135"
        },
        {
          "id": "6",
          "patient_name": "Jamal Hossain",
          "age_gender": "36Y • Male",
          "time": "12:00 PM",
          "chief_complaint": "Back pain",
          "status": "pending",
          "bed_or_room": "OPD-2",
          "details": "Lower back pain for 5 days. Pain increases while sitting. No trauma history.",
          "reportedBy": "Reception",
          "patientId": "P-1142"
        },
        {
          "id": "7",
          "patient_name": "Nasima Begum",
          "age_gender": "48Y • Female",
          "time": "12:30 PM",
          "chief_complaint": "High blood pressure",
          "status": "pending",
          "bed_or_room": "OPD-1",
          "details": "BP recorded 160/100. Known hypertensive patient. Came for follow-up.",
          "reportedBy": "Nurse Karim",
          "patientId": "P-1150"
        },

        // ========== COMPLETED (Done) ==========
        {
          "id": "8",
          "patient_name": "Abdul Kader",
          "age_gender": "50Y • Male",
          "time": "08:15 AM",
          "chief_complaint": "Hypertension review",
          "status": "completed",
          "bed_or_room": "OPD-1",
          "details": "BP controlled with current medication. Advised to continue same dose. Next visit after 1 month.",
          "reportedBy": "Dr. Ahmed",
          "patientId": "P-1001"
        },
        {
          "id": "9",
          "patient_name": "Nasrin Sultana",
          "age_gender": "41Y • Female",
          "time": "08:45 AM",
          "chief_complaint": "Thyroid follow-up",
          "status": "completed",
          "bed_or_room": "OPD-3",
          "details": "TSH level normal. Continue current thyroxine dose. Review after 3 months.",
          "reportedBy": "Dr. Ahmed",
          "patientId": "P-1008"
        },
        {
          "id": "10",
          "patient_name": "Hasan Ali",
          "age_gender": "55Y • Male",
          "time": "09:00 AM",
          "chief_complaint": "Diabetes checkup",
          "status": "completed",
          "bed_or_room": "OPD-2",
          "details": "Fasting sugar 110. Good control. Continue metformin. Advised diet and exercise.",
          "reportedBy": "Dr. Ahmed",
          "patientId": "P-1015"
        },
      ]
    };

    return DashboardModel.fromJson(demo).toEntity();
  }
}