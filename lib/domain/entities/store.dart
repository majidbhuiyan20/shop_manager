class Store {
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

  Store({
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

  Store copyWith({
    String? id,
    String? name,
    String? ownerName,
    String? phoneNumber,
    String? address,
    String? logoPath,
    String? currency,
    double? taxRate,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Store(
      id: id ?? this.id,
      name: name ?? this.name,
      ownerName: ownerName ?? this.ownerName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      address: address ?? this.address,
      logoPath: logoPath ?? this.logoPath,
      currency: currency ?? this.currency,
      taxRate: taxRate ?? this.taxRate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
