import 'package:qpi_management/core/baseModel.dart';

class Usermodel extends Basemodel<Usermodel> {
  final String name;
  final String lastName;
  final String email;
  final String? idNo;
  final String? companyId;
  final String? role;
  final String pass;
  Usermodel({
    required this.name,
    required this.lastName,
    required this.email,
    this.idNo,
    this.companyId,
    this.role,
    required this.pass,
  });

  @override
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'last_name': lastName,
      'email': email,
      'idNo': idNo,
      'company_id': companyId,
      'role': role,
      'pass': pass,
    };
  }

  @override
  fromMap(Map<String, dynamic> fromJson) {
    throw UnimplementedError();
  }
}
