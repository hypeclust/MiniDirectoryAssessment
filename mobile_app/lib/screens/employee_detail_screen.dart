import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../models/employee.dart';

class EmployeeDetailScreen extends StatelessWidget {
  const EmployeeDetailScreen({
    required this.employee,
    super.key,
  });

  final Employee employee;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(employee.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.center,
              child: CircleAvatar(
                radius: 48,
                backgroundImage: employee.photoUrl.isNotEmpty
                    ? CachedNetworkImageProvider(employee.photoUrl)
                    : null,
                onBackgroundImageError: (exception, stackTrace) {
                  // Image loading error is handled gracefully
                },
                child: employee.photoUrl.isEmpty
                    ? const Icon(Icons.person, size: 48)
                    : null, // Fallback icon if image fails
              ),
            ),
            const SizedBox(height: 32),
            _DetailRow(label: 'Role', value: employee.role),
            const SizedBox(height: 16),
            _DetailRow(label: 'Email', value: employee.email),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: theme.textTheme.labelMedium?.copyWith(
            color: theme.colorScheme.primary,
            letterSpacing: 1.1,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: theme.textTheme.titleMedium,
        ),
      ],
    );
  }
}



