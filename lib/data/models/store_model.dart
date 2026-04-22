import '../../domain/entities/store.dart';

class StoreModel {
  final String id;
  final String name;
  final String ownerName;
  final String phoneNumber;
  final String address;
  final String? logoPath;
  final String currency;
  final double taxRate;
  final DateTime createdAt;
  final DateTime updatedAt;

  StoreModel({
    required this.id,
    required this.name,
    required this.ownerName,
    required this.phoneNumber,
    required this.address,
    this.logoPath,
    required this.currency,
    required this.taxRate,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Convert to entity
  Store toEntity() {
    return Store(
      id: id,
      name: name,
      ownerName: ownerName,
      phoneNumber: phoneNumber,
      address: address,
      logoPath: logoPath,
      currency: currency,
      taxRate: taxRate,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  /// Create from entity
  factory StoreModel.fromEntity(Store store) {
    return StoreModel(
      id: store.id,
      name: store.name,
      ownerName: store.ownerName,
      phoneNumber: store.phoneNumber,
      address: store.address,
      logoPath: store.logoPath,
      currency: store.currency,
      taxRate: store.taxRate,
      createdAt: store.createdAt,
      updatedAt: store.updatedAt,
    );
  }

  /// Convert to JSON for database
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'ownerName': ownerName,
      'phoneNumber': phoneNumber,
      'address': address,
      'logoPath': logoPath,
      'currency': currency,
      'taxRate': taxRate,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  /// Create from JSON
  factory StoreModel.fromJson(Map<String, dynamic> json) {
    return StoreModel(
      id: json['id'] as String,
      name: json['name'] as String,
      ownerName: json['ownerName'] as String,
      phoneNumber: json['phoneNumber'] as String,
      address: json['address'] as String,
      logoPath: json['logoPath'] as String?,
      currency: json['currency'] as String,
      taxRate: (json['taxRate'] as num).toDouble(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }
}
