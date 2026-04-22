class Supplier {
  final String id;
  final String name;
  final String companyName;
  final String phoneNumber;
  final String? email;
  final String address;
  final List<String> productCategories;
  final DateTime createdAt;
  final DateTime updatedAt;

  Supplier({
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

  Supplier copyWith({
    String? id,
    String? name,
    String? companyName,
    String? phoneNumber,
    String? email,
    String? address,
    List<String>? productCategories,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Supplier(
      id: id ?? this.id,
      name: name ?? this.name,
      companyName: companyName ?? this.companyName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      address: address ?? this.address,
      productCategories: productCategories ?? this.productCategories,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
