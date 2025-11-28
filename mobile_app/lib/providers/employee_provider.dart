import 'package:flutter/foundation.dart';

import '../models/employee.dart';
import '../services/employee_service.dart';

class EmployeeProvider extends ChangeNotifier {
  EmployeeProvider(this._service);

  final EmployeeService _service;

  List<Employee> _employees = [];
  bool _isLoading = false;
  String? _error;
  String _query = '';
  bool _hasAttemptedLoad = false;

  List<Employee> get employees {
    if (_query.isEmpty) {
      return _employees;
    }
    final lowerQuery = _query.toLowerCase();
    return _employees
        .where((employee) => employee.name.toLowerCase().contains(lowerQuery))
        .toList(growable: false);
  }

  List<Employee> get allEmployees => _employees;

  bool get isLoading => _isLoading;

  String? get error => _error;

  Future<void> loadEmployees({bool forceRefresh = false}) async {
    if (_isLoading) return;

    if (_employees.isNotEmpty && !forceRefresh) return;

    // Only retry if explicitly requested via forceRefresh
    if (_hasAttemptedLoad && _error != null && !forceRefresh) return;

    _setLoading(true);
    _hasAttemptedLoad = true;

    try {
      _error = null;
      _employees = await _service.fetchEmployees();
    } catch (err) {
      // Extract user-friendly error message
      if (err is EmployeeApiException) {
        _error = err.message;
      } else {
        _error = 'An unexpected error occurred: ${err.toString()}';
      }
      // Clear employees on error to show error state
      _employees = [];
    } finally {
      _setLoading(false);
    }
  }

  Future<void> refreshEmployees() async {
    _employees = [];
    await loadEmployees(forceRefresh: true);
  }

  Future<Employee> createEmployee(Employee employee) async {
    _setLoading(true);
    try {
      _error = null;
      final createdEmployee = await _service.createEmployee(employee);
      _employees.add(createdEmployee);
      notifyListeners();
      return createdEmployee;
    } catch (err) {
      if (err is EmployeeApiException) {
        _error = err.message;
      } else {
        _error = 'Failed to create employee: ${err.toString()}';
      }
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  void updateQuery(String value) {
    _query = value;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
