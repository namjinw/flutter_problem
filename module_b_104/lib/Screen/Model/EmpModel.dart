class EmpModel {
  final int id;
  final String name;
  final String department;
  final String position;
  final String profileimage;

  EmpModel({
    required this.id,
    required this.name,
    required this.department,
    required this.position,
    required this.profileimage,
  });

  factory EmpModel.fromJson(Map<String, dynamic> json) {
    return EmpModel(
        id: json['id'],
        name: json['name'],
        department: json['department'],
        position: json['position'],
        profileimage: json['profileImage']
    );
  }
}
