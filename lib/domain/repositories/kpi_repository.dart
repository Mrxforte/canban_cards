import '../../data/models/kpi_model.dart';

abstract class KpiRepository {
  Future<List<KpiModel>> getKpis();
}
