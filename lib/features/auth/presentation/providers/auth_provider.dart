import 'package:flutter/foundation.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoading = false;
  String? _errorMessage;
  bool _isLoggedIn = false;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isLoggedIn => _isLoggedIn;

  Future<bool> login({required String phone, required String password}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 1000));

    if (phone.isEmpty || password.isEmpty) {
      _errorMessage = 'মোবাইল নাম্বার ও পাসওয়ার্ড দিন';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    // Demo Login
    if (phone == '01727300421' && password == '123456') {
      _isLoggedIn = true;
      _isLoading = false;
      notifyListeners();
      return true;
    }

    _errorMessage = 'ভুল মোবাইল নাম্বার বা পাসওয়ার্ড';
    _isLoading = false;
    notifyListeners();
    return false;
  }

  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }
}