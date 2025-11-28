import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

import 'config/api_config.dart';
import 'providers/employee_provider.dart';
import 'screens/employee_list_screen.dart';
import 'services/employee_service.dart';

void main() {
  // Print API configuration on startup for debugging
  print('Mini Directory App Starting...');
  print('API Base URL: ${ApiConfig.baseUrl}');
  print('API Config Valid: ${ApiConfig.isValid}');
  
  runApp(const MiniDirectoryApp());
}

class MiniDirectoryApp extends StatelessWidget {
  const MiniDirectoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => EmployeeProvider(EmployeeService(http.Client())),
        ),
      ],
      child: MaterialApp(
        title: 'Mini Directory',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
          useMaterial3: true,
        ),
        home: const EmployeeListScreen(),
      ),
    );
  }
}
