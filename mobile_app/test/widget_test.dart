// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;

import 'package:mobile_app/models/employee.dart';
import 'package:mobile_app/providers/employee_provider.dart';
import 'package:mobile_app/services/employee_service.dart';

void main() {
  test('EmployeeProvider filters employees by name', () async {
    final provider = EmployeeProvider(_FakeEmployeeService());

    await provider.loadEmployees(forceRefresh: true);
    expect(provider.employees.length, 2);

    provider.updateQuery('john');
    expect(provider.employees.single.name, 'John Doe');
  });
}

class _FakeEmployeeService extends EmployeeService {
  _FakeEmployeeService() : super(http.Client());

  @override
  Future<List<Employee>> fetchEmployees() async {
    return const [
      Employee(
        id: 1,
        name: 'John Doe',
        role: 'Software Engineer',
        email: 'john.doe@example.com',
        photoUrl: 'https://example.com/1',
      ),
      Employee(
        id: 2,
        name: 'Jane Smith',
        role: 'Product Manager',
        email: 'jane.smith@example.com',
        photoUrl: 'https://example.com/2',
      ),
    ];
  }
}
