import '../../domain/entities/unit.dart';

abstract class UnitRepository {
  Future<void> addUnit(Unit unit);
  Future<List<Unit>> getAllUnits();
  Future<Unit?> getUnitById(String id);
  Future<void> updateUnit(Unit unit);
  Future<void> deleteUnit(String id);
}
