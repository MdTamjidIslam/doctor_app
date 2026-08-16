import 'package:flutter/foundation.dart';
import '../../domain/entities/dashboard_entity.dart';
import '../../data/repositories/dashboard_repository.dart';

enum DashboardStatus { initial, loading, loaded, error }

class DashboardProvider extends ChangeNotifier {
  final DashboardRepository repository;

  DashboardProvider({required this.repository});

  DashboardStatus _status = DashboardStatus.initial;
  DashboardEntity? _dashboard;
  String? _errorMessage;

  DashboardStatus get status => _status;
  DashboardEntity? get dashboard => _dashboard;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _status == DashboardStatus.loading;

  Future<void> fetchDashboard() async {
    _status = DashboardStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _dashboard = await repository.getDashboardData();
      _status = DashboardStatus.loaded;
    } catch (e) {
      _status = DashboardStatus.error;
      _errorMessage = e.toString();
    }
    notifyListeners();
  }

  void refresh() {
    fetchDashboard();
  }
}