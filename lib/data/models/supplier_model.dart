import '../../domain/entities/supplier.dart';

class SupplierModel {
  final String id;
  final String name;
  final String companyName;
  final String phoneNumber;
  final String? email;
  final String address;
  final List<String> productCategories;
  final DateTime createdAt;
  final DateTime updatedAt;

  SupplierModel({
    required this.id,
    required this.name,
    required this.companyName,
    required this.phoneNumber,
    this.email,
    required this.address,
    required this.productCategories,
    required this.createdAt,
    required this.updatedAt,
  });

  Supplier toEntity() {
    return Supplier(
      id: id,
      name: name,
      companyName: companyName,
      phoneNumber: phoneNumber,
      email: email,
      address: address,
      productCategories: productCategories,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  factory SupplierModel.fromEntity(Supplier supplier) {
    return SupplierModel(
      id: supplier.id,
      name: supplier.name,
      companyName: supplier.companyName,
      phoneNumber: supplier.phoneNumber,
      email: supplier.email,
      address: supplier.address,
      productCategories: supplier.productCategories,
      createdAt: supplier.createdAt,
      updatedAt: supplier.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'companyName': companyName,
      'phoneNumber': phoneNumber,
      'email': email,
      'address': address,
      'productCategories': productCategories.join(','),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory SupplierModel.fromJson(Map<String, dynamic> json) {
    return SupplierModel(
      id: json['id'] as String,
      name: json['name'] as String,
      companyName: json['companyName'] as String,
      phoneNumber: json['phoneNumber'] as String,
      email: json['email'] as String?,
      address: json['address'] as String,
      productCategories: (json['productCategories'] as String).split(','),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }
}
