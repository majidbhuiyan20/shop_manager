import '../../domain/entities/unit.dart';

class UnitModel {
  final String id;
  final String name;
  final String shortName;
  final String? description;
  final DateTime createdAt;
  final DateTime updatedAt;

  UnitModel({
    required this.id,
    required this.name,
    required this.shortName,
    this.description,
    required this.createdAt,
    required this.updatedAt,
  });

  Unit toEntity() {
    return Unit(
      id: id,
      name: name,
      shortName: shortName,
      description: description,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  factory UnitModel.fromEntity(Unit unit) {
    return UnitModel(
      id: unit.id,
      name: unit.name,
      shortName: unit.shortName,
      description: unit.description,
      createdAt: unit.createdAt,
      updatedAt: unit.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'shortName': shortName,
      'description': description,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory UnitModel.fromJson(Map<String, dynamic> json) {
    return UnitModel(
      id: json['id'] as String,
      name: json['name'] as String,
      shortName: json['shortName'] as String,
      description: json['description'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }
}
