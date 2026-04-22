import '../../domain/entities/unit.dart';
import '../../domain/repositories/unit_repository.dart';
import '../datasources/unit_local_datasource.dart';
import '../models/unit_model.dart';

class UnitRepositoryImpl implements UnitRepository {
  final UnitLocalDataSource unitLocalDataSource;

  UnitRepositoryImpl(this.unitLocalDataSource);

  @override
  Future<void> addUnit(Unit unit) async {
    final unitModel = UnitModel.fromEntity(unit);
    await unitLocalDataSource.addUnit(unitModel);
  }

  @override
  Future<List<Unit>> getAllUnits() async {
    final units = await unitLocalDataSource.getAllUnits();
    return units.map((model) => model.toEntity()).toList();
  }

  @override
  Future<Unit?> getUnitById(String id) async {
    final unit = await unitLocalDataSource.getUnitById(id);
    return unit?.toEntity();
  }

  @override
  Future<void> updateUnit(Unit unit) async {
    final unitModel = UnitModel.fromEntity(unit);
    await unitLocalDataSource.updateUnit(unitModel);
  }

  @override
  Future<void> deleteUnit(String id) async {
    await unitLocalDataSource.deleteUnit(id);
  }
}
