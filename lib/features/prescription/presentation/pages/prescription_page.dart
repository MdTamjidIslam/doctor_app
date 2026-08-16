// lib/features/prescription/presentation/pages/prescription_page.dart
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/widgets/glass_button.dart';
import '../../../../core/widgets/glass_container.dart';
import '../widgets/prescription_card.dart';
import '../widgets/new_prescription_dialog.dart';
import '../widgets/prescription_details_sheet.dart';

class PrescriptionPage extends StatefulWidget {
  const PrescriptionPage({super.key});

  @override
  State<PrescriptionPage> createState() => _PrescriptionPageState();
}

class _PrescriptionPageState extends State<PrescriptionPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
              Color(0xFF0B1426),  // ড্যাশবোর্ডের মতো
              Color(0xFF12253D),  // ড্যাশবোর্ডের মতো
              Color(0xFF0F1C2E),  // ড্যাশবোর্ডের মতো
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              _buildTabBar(),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: const [
                    AllPrescriptionsTab(),
                    MyPrescriptionsTab(),
                    DraftsTab(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: _buildFAB(),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Prescriptions 💊',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Manage your prescriptions',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.45), // ড্যাশবোর্ডের মতো
                  fontSize: 13,
                ),
              ),
            ],
          ),
          _glassIcon(
            icon: Icons.search,
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06), // ড্যাশবোর্ডের মতো
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(0.08)), // ড্যাশবোর্ডের মতো
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF00E5FF), Color(0xFF00B4D8)], // ড্যাশবোর্ডের মতো
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        labelColor: Colors.white,
        unselectedLabelColor: Colors.white.withOpacity(0.4),
        labelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        tabs: const [
          Tab(text: 'All'),
          Tab(text: 'My Prescriptions'),
          Tab(text: 'Drafts'),
        ],
      ),
    );
  }

  Widget _buildFAB() {
    return FloatingActionButton(
      onPressed: () {
        _showNewPrescriptionDialog(context);
      },
      backgroundColor: const Color(0xFF00E5FF), // ড্যাশবোর্ডের মতো
      child: const Icon(Icons.add, color: Colors.white),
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

  void _showNewPrescriptionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: NewPrescriptionDialog(
          onSave: (data) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Prescription saved successfully!'),
                backgroundColor: Color(0xFF69F0AE), // ড্যাশবোর্ডের মতো
              ),
            );
          },
        ),
      ),
    );
  }
}

// ===================== ALL PRESCRIPTIONS TAB =====================
class AllPrescriptionsTab extends StatelessWidget {
  const AllPrescriptionsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final prescriptions = _getDemoPrescriptions();

    if (prescriptions.isEmpty) {
      return _buildEmptyState(context);
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      physics: const BouncingScrollPhysics(),
      itemCount: prescriptions.length,
      itemBuilder: (context, index) {
        final prescription = prescriptions[index];
        return PrescriptionCard(
          prescription: prescription,
          onTap: () {
            _showPrescriptionDetails(context, prescription);
          },
          onEdit: () {
            _showEditPrescription(context, prescription);
          },
          onDelete: () {
            _showDeleteConfirmation(context, prescription);
          },
        );
      },
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.medication_liquid_rounded,
            color: Colors.white.withOpacity(0.1),
            size: 80,
          ),
          const SizedBox(height: 16),
          Text(
            'No Prescriptions Yet',
            style: TextStyle(
              color: Colors.white.withOpacity(0.3),
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Create your first prescription',
            style: TextStyle(
              color: Colors.white.withOpacity(0.2),
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 20),
          GlassButton(
            text: 'Create Prescription',
            onPressed: () {},
            icon: Icons.add,
            color: const Color(0xFF00E5FF),
          ),
        ],
      ),
    );
  }

  void _showPrescriptionDetails(BuildContext context, dynamic prescription) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => PrescriptionDetailsSheet(prescription: prescription),
    );
  }

  void _showEditPrescription(BuildContext context, dynamic prescription) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: NewPrescriptionDialog(
          prescription: prescription,
          onSave: (data) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Prescription updated successfully!'),
                backgroundColor: Color(0xFF69F0AE),
              ),
            );
          },
        ),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, dynamic prescription) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF12253D),
        title: const Text(
          'Delete Prescription',
          style: TextStyle(color: Colors.white),
        ),
        content: Text(
          'Are you sure you want to delete "${prescription['patientName']}" prescription?',
          style: TextStyle(color: Colors.white.withOpacity(0.7)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(color: Colors.white.withOpacity(0.5)),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Prescription deleted!'),
                  backgroundColor: Color(0xFFFF5252),
                ),
              );
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: Color(0xFFFF5252)),
            ),
          ),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> _getDemoPrescriptions() {
    return [
      {
        'id': 'P001',
        'patientName': 'Rahim Ahmed',
        'doctorName': 'Dr. Hasan',
        'date': '2026-08-15',
        'medicines': [
          {'name': 'Paracetamol', 'dose': '500mg', 'frequency': '3 times daily', 'duration': '5 days'},
          {'name': 'Amoxicillin', 'dose': '250mg', 'frequency': '2 times daily', 'duration': '7 days'},
        ],
        'diagnosis': 'Fever with cough',
        'status': 'Active',
        'notes': 'Take medicine after meal',
      },
      {
        'id': 'P002',
        'patientName': 'Sabina Yasmin',
        'doctorName': 'Dr. Fatema',
        'date': '2026-08-14',
        'medicines': [
          {'name': 'Omeprazole', 'dose': '20mg', 'frequency': '1 time daily', 'duration': '14 days'},
        ],
        'diagnosis': 'Gastric Ulcer',
        'status': 'Completed',
        'notes': 'Avoid spicy food',
      },
      {
        'id': 'P003',
        'patientName': 'Md. Abdullah',
        'doctorName': 'Dr. Karim',
        'date': '2026-08-13',
        'medicines': [
          {'name': 'Losartan', 'dose': '50mg', 'frequency': '1 time daily', 'duration': '30 days'},
          {'name': 'Amlodipine', 'dose': '5mg', 'frequency': '1 time daily', 'duration': '30 days'},
        ],
        'diagnosis': 'Hypertension',
        'status': 'Draft',
        'notes': 'Check BP regularly',
      },
    ];
  }
}

// ===================== MY PRESCRIPTIONS TAB =====================
class MyPrescriptionsTab extends StatelessWidget {
  const MyPrescriptionsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final prescriptions = [
      {
        'id': 'P004',
        'patientName': 'Maria Khan',
        'doctorName': 'Dr. Hasan',
        'date': '2026-08-16',
        'medicines': [
          {'name': 'Azithromycin', 'dose': '500mg', 'frequency': '1 time daily', 'duration': '3 days'},
        ],
        'diagnosis': 'Respiratory Infection',
        'status': 'Active',
        'notes': 'Complete the full course',
      },
    ];

    if (prescriptions.isEmpty) {
      return Center(
        child: Text(
          'No prescriptions created by you',
          style: TextStyle(
            color: Colors.white.withOpacity(0.3),
            fontSize: 16,
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      physics: const BouncingScrollPhysics(),
      itemCount: prescriptions.length,
      itemBuilder: (context, index) {
        final prescription = prescriptions[index];
        return PrescriptionCard(
          prescription: prescription,
          onTap: () {
            // প্রেসক্রিপশন ডিটেইলস দেখানো
            _showPrescriptionDetails(context, prescription);
          },
          onEdit: () {
            // প্রেসক্রিপশন এডিট করা
            _showEditPrescription(context, prescription);
          },
          onDelete: () {
            // প্রেসক্রিপশন ডিলিট করা
            _showDeleteConfirmation(context, prescription);
          },
        );
      },
    );
  }

  void _showPrescriptionDetails(BuildContext context, dynamic prescription) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => PrescriptionDetailsSheet(prescription: prescription),
    );
  }

  void _showEditPrescription(BuildContext context, dynamic prescription) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: NewPrescriptionDialog(
          prescription: prescription,
          onSave: (data) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Prescription updated successfully!'),
                backgroundColor: Color(0xFF69F0AE),
              ),
            );
          },
        ),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, dynamic prescription) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF12253D),
        title: const Text(
          'Delete Prescription',
          style: TextStyle(color: Colors.white),
        ),
        content: Text(
          'Are you sure you want to delete "${prescription['patientName']}" prescription?',
          style: TextStyle(color: Colors.white.withOpacity(0.7)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(color: Colors.white.withOpacity(0.5)),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Prescription deleted!'),
                  backgroundColor: Color(0xFFFF5252),
                ),
              );
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: Color(0xFFFF5252)),
            ),
          ),
        ],
      ),
    );
  }
}

// ===================== DRAFTS TAB =====================
class DraftsTab extends StatelessWidget {
  const DraftsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final drafts = [
      {
        'id': 'P005',
        'patientName': 'Jesmin Akter',
        'doctorName': 'Dr. Fatema',
        'date': '2026-08-16',
        'medicines': [
          {'name': 'Metformin', 'dose': '500mg', 'frequency': '2 times daily', 'duration': '15 days'},
        ],
        'diagnosis': 'Diabetes Type 2',
        'status': 'Draft',
        'notes': 'Monitor blood sugar',
      },
    ];

    if (drafts.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.drafts,
              color: Colors.white.withOpacity(0.1),
              size: 64,
            ),
            const SizedBox(height: 12),
            Text(
              'No Draft Prescriptions',
              style: TextStyle(
                color: Colors.white.withOpacity(0.3),
                fontSize: 16,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      physics: const BouncingScrollPhysics(),
      itemCount: drafts.length,
      itemBuilder: (context, index) {
        final draft = drafts[index];
        return PrescriptionCard(
          prescription: draft,
          onTap: () {
            // ড্রাফ্ট ডিটেইলস দেখানো
            _showDraftDetails(context, draft);
          },
          onEdit: () {
            // ড্রাফ্ট এডিট করা
            _showEditDraft(context, draft);
          },
          onDelete: () {
            // ড্রাফ্ট ডিলিট করা
            _showDeleteDraftConfirmation(context, draft);
          },
          isDraft: true,
        );
      },
    );
  }

  void _showDraftDetails(BuildContext context, dynamic draft) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => PrescriptionDetailsSheet(prescription: draft),
    );
  }

  void _showEditDraft(BuildContext context, dynamic draft) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: NewPrescriptionDialog(
          prescription: draft,
          onSave: (data) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Draft updated successfully!'),
                backgroundColor: Color(0xFF69F0AE),
              ),
            );
          },
        ),
      ),
    );
  }

  void _showDeleteDraftConfirmation(BuildContext context, dynamic draft) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF12253D),
        title: const Text(
          'Delete Draft',
          style: TextStyle(color: Colors.white),
        ),
        content: Text(
          'Are you sure you want to delete "${draft['patientName']}" draft?',
          style: TextStyle(color: Colors.white.withOpacity(0.7)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(color: Colors.white.withOpacity(0.5)),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Draft deleted!'),
                  backgroundColor: Color(0xFFFF5252),
                ),
              );
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: Color(0xFFFF5252)),
            ),
          ),
        ],
      ),
    );
  }
}