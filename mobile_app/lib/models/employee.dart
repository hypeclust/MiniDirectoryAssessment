class Employee {
  const Employee({
    required this.id,
    required this.name,
    required this.role,
    required this.email,
    required this.photoUrl,
  });

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      id: json['id'] as int,
      name: json['name'] as String,
      role: json['role'] as String,
      email: json['email'] as String,
      photoUrl: json['photoUrl'] as String,
    );
  }

  final int id;
  final String name;
  final String role;
  final String email;
  final String photoUrl;
}
