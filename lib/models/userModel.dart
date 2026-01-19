class Usermodel {
  final String name;
  final String lastName;
  final String? idNo;
  final String? companyId;
  final String? role;
  final String pass;
  Usermodel({
    required this.name,
    required this.lastName,
    this.idNo,
    this.companyId,
    this.role,
    required this.pass,
  });
}
