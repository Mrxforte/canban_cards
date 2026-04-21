import '../repositories/kpi_repository.dart';
import '../../data/models/kpi_model.dart';

class GetKpis {
  final KpiRepository repository;

  GetKpis(this.repository);

  Future<List<KpiModel>> call() async {
    return await repository.getKpis();
  }
}
