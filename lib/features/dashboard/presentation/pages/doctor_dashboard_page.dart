import 'dart:ui';
import 'package:doctor_app/features/dashboard/presentation/pages/patient_details_page.dart';
import 'package:doctor_app/features/dashboard/presentation/pages/patients_list_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/glass_theme.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../auth/presentation/pages/login_page.dart';
import '../../../prescription/presentation/pages/prescription_page.dart';
import '../providers/dashboard_provider.dart';
import '../../domain/entities/dashboard_entity.dart';

class DoctorDashboardPage extends StatefulWidget {
  const DoctorDashboardPage({super.key});

  @override
  State<DoctorDashboardPage> createState() => _DoctorDashboardPageState();
}

class _DoctorDashboardPageState extends State<DoctorDashboardPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DashboardProvider>().fetchDashboard();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          child: Consumer<DashboardProvider>(
            builder: (context, provider, _) {
              if (provider.isLoading && provider.dashboard == null) {
                return const Center(
                  child: CircularProgressIndicator(
                    color: Color(0xFF00E5FF),
                    strokeWidth: 2.2,
                  ),
                );
              }

              if (provider.status == DashboardStatus.error) {
                return _buildError(provider);
              }

              final data = provider.dashboard!;

              return RefreshIndicator(
                color: const Color(0xFF00E5FF),
                backgroundColor: Colors.black54,
                onRefresh: () async => provider.refresh(),
                child: CustomScrollView(
                  physics: const BouncingScrollPhysics(
                    parent: AlwaysScrollableScrollPhysics(),
                  ),
                  slivers: [
                    // Header
                    _buildHeader(context),

                    // Stats Card
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
                        child: _buildStats(data),
                      ),
                    ),

                    // Quick Actions
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 22, 16, 0),
                        child: _buildQuickActions(),
                      ),
                    ),

                    // Section Title
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 26, 20, 12),
                        child: Row(
                          children: [
                            Container(
                              width: 3,
                              height: 15,
                              decoration: BoxDecoration(
                                color: const Color(0xFF00E5FF),
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              "Today's Patients",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15.5,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.2,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              '${data.todayAppointments.length} patients',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.45),
                                fontSize: 12.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Patient List
                    SliverList(
                      // ... (list)
                      delegate: // ... (list)
                      // ... (list)
                      SliverChildBuilderDelegate(
                            (context, index) {
                              final appointment = data.todayAppointments[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 5),
                            child: GestureDetector(
                              onTap: () {
                                // PatientDetailsPage এ যাবে
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => PatientDetailsPage(patient: appointment),
                                  ),
                                );
                              },
                              child: _buildPatientCard(
                                  data.todayAppointments[index]),
                            ),
                          );
                        },
                        childCount: data.todayAppointments.length,
                      ),
                    ),

                    const SliverToBoxAdapter(child: SizedBox(height: 40)),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  // ===================== HEADER =====================
  Widget _buildHeader(BuildContext context) {
    return // ... (header)
      SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 12, 12),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF00E5FF).withOpacity(0.7),
                      const Color(0xFF00E5FF).withOpacity(0.15),
                    ],
                  ),
                ),
                child: const CircleAvatar(
                  radius: 21,
                  backgroundColor: Color(0xFF0F1C2E),
                  child: Icon(Icons.person_rounded, color: Colors.white, size: 24),
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Good Morning',
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: 12,
                        letterSpacing: 0.3,
                      ),
                    ),
                    SizedBox(height: 1),
                    Text(
                      'Dr. Ahmed Hasan',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              _glassIcon(
                icon: Icons.logout_rounded,
                onTap: () {
                  context.read<AuthProvider>().logout();
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginPage()),
                  );
                },
              ),
            ],
          ),
        ),
      );
  }

  // ===================== STATS =====================
  Widget _buildStats(DashboardEntity data) {
    // in_progress count বের করা
    final progressCount = data.todayAppointments
        .where((p) => p.status == 'in_progress')
        .length;

    return _glassBox(
      borderRadius: 18,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 2),
      child: Row(
        children: [
          // TOTAL
          _statItem(
            'Total',
            data.todayPatients.toString(),
            const Color(0xFF00E5FF),
            Icons.people_alt_rounded,
                () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PatientsListPage(
                    title: 'All Patients',
                    filter: 'all',
                    allPatients: data.todayAppointments,
                  ),
                ),
              );
            },
          ),
          _vDivider(),

          // PENDING (শুধু waiting)
          _statItem(
            'Pending',
            data.pendingAppointments.toString(),
            const Color(0xFFFFB74D),
            Icons.schedule_rounded,
                () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PatientsListPage(
                    title: 'Pending Patients',
                    filter: 'pending',
                    allPatients: data.todayAppointments,
                  ),
                ),
              );
            },
          ),
          _vDivider(),

          // PROGRESS (শুধু in_progress)
          _statItem(
            'Progress',
            progressCount.toString(),
            const Color(0xFF40C4FF),
            Icons.play_circle_outline_rounded,
                () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PatientsListPage(
                    title: 'In Progress',
                    filter: 'progress',
                    allPatients: data.todayAppointments,
                  ),
                ),
              );
            },
          ),
          _vDivider(),

          // DONE
          _statItem(
            'Done',
            data.completedToday.toString(),
            const Color(0xFF69F0AE),
            Icons.check_circle_outline_rounded,
                () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PatientsListPage(
                    title: 'Completed Patients',
                    filter: 'done',
                    allPatients: data.todayAppointments,
                  ),
                ),
              );
            },
          ),
          _vDivider(),

          // CRITICAL
          _statItem(
            'Critical',
            data.criticalAlerts.toString(),
            const Color(0xFFFF5252),
            Icons.priority_high_rounded,
                () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PatientsListPage(
                    title: 'Critical Patients',
                    filter: 'critical',
                    allPatients: data.todayAppointments,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _statItem(
      String label,
      String value,
      Color color,
      IconData icon,
      VoidCallback? onTap,
      ) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            Icon(icon, size: 17, color: color.withOpacity(0.9)),
            const SizedBox(height: 6),
            Text(
              value,
              style: TextStyle(
                color: color,
                fontSize: 19,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                color: Colors.white.withOpacity(0.5),
                fontSize: 11,
                letterSpacing: 0.2,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _vDivider() {
    return Container(
      height: 36,
      width: 1,
      color: Colors.white.withOpacity(0.08),
    );
  }

  // ===================== QUICK ACTIONS =====================
  Widget _buildQuickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Actions',
          style: TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _actionCard(
                icon: Icons.medication_liquid_rounded,
                title: 'Prescription',
                color: const Color(0xFF00E5FF),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const PrescriptionPage()),
                  );
                },
              ),
            ),
            const SizedBox(width: 11),
            Expanded(
              child: _actionCard(
                icon: Icons.edit_note_rounded,
                title: 'Write Note',
                color: const Color(0xFFB388FF),
                onTap: () {},
              ),
            ),
          ],
        ),
        const SizedBox(height: 11),
        Row(
          children: [
            Expanded(
              child: _actionCard(
                icon: Icons.biotech_rounded,
                title: 'Lab Order',
                color: const Color(0xFFFFB74D),
                onTap: () {},
              ),
            ),
            const SizedBox(width: 11),
            Expanded(
              child: _actionCard(
                icon: Icons.local_pharmacy_rounded,
                title: 'Medicine',
                color: const Color(0xFF69F0AE),
                onTap: () {},
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _actionCard({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: _glassBox(
        borderRadius: 14,
        padding: const EdgeInsets.symmetric(vertical: 15),
        child: Column(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color.withOpacity(0.15),
                border: Border.all(color: color.withOpacity(0.25)),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===================== PATIENT CARD =====================
  Widget _buildPatientCard(AppointmentEntity a) {
    late Color statusColor;
    late String statusText;

    switch (a.status) {
      case 'in_progress':
        statusColor = const Color(0xFF00E5FF);
        statusText = 'In Progress';
        break;
      case 'completed':
        statusColor = const Color(0xFF69F0AE);
        statusText = 'Completed';
        break;
      case 'critical':
        statusColor = const Color(0xFFFF5252);
        statusText = 'Critical';
        break;
      default:
        statusColor = const Color(0xFFFFB74D);
        statusText = 'pending';
    }

    return GestureDetector(
      onTap: () {
        // Patient Details Page এ যাবে
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PatientDetailsPage(patient: a),
          ),
        );
      },
      child: _glassBox(
        borderRadius: 16,
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    a.patientName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: statusColor.withOpacity(0.35)),
                  ),
                  child: Text(
                    statusText,
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 5),
            Text(
              '${a.ageGender}  •  ${a.time}',
              style: TextStyle(
                color: Colors.white.withOpacity(0.48),
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 9),
            Text(
              a.chiefComplaint,
              style: TextStyle(
                color: Colors.white.withOpacity(0.85),
                fontSize: 13,
                height: 1.3,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.location_on_outlined,
                    size: 13, color: Colors.white.withOpacity(0.4)),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    a.bedOrRoom,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.4),
                      fontSize: 11.5,
                    ),
                  ),
                ),
                if (a.status == 'pending')
                  _miniButton('Start', const Color(0xFF00E5FF), () {}),
                if (a.status == 'in_progress')
                  _miniButton('Complete', const Color(0xFF69F0AE), () {}),
                if (a.status == 'critical')
                  _miniButton('🚨 Emergency', const Color(0xFFFF5252), () {
                    // জরুরি অ্যাকশন
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('🚨 Emergency alert sent!'),
                        backgroundColor: Color(0xFFFF5252),
                      ),
                    );
                  }),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _miniButton(String text, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.35)),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: color,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  // ===================== GLASS BOX =====================
  Widget _glassBox({
    required Widget child,
    required double borderRadius,
    EdgeInsetsGeometry? padding,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.16),
                Colors.white.withOpacity(0.05),
              ],
            ),
            border: Border.all(
              color: Colors.white.withOpacity(0.18),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.25),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }

  Widget _glassIcon({required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(11),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.07),
              borderRadius: BorderRadius.circular(11),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: Icon(icon, color: Colors.white60, size: 18),
          ),
        ),
      ),
    );
  }

  // ===================== ERROR =====================
  Widget _buildError(DashboardProvider provider) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.cloud_off_rounded,
              size: 46, color: Colors.white.withOpacity(0.35)),
          const SizedBox(height: 14),
          Text(
            provider.errorMessage ?? 'Something went wrong',
            style: const TextStyle(color: Colors.white54, fontSize: 13.5),
          ),
          const SizedBox(height: 18),
          GestureDetector(
            onTap: provider.refresh,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFF00E5FF).withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                    color: const Color(0xFF00E5FF).withOpacity(0.35)),
              ),
              child: const Text(
                'Try Again',
                style: TextStyle(
                  color: Color(0xFF00E5FF),
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}