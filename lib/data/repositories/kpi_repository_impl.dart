import '../../domain/repositories/kpi_repository.dart';
import '../datasources/kpi_remote_datasource.dart';
import '../models/kpi_model.dart';

class KpiRepositoryImpl implements KpiRepository {
  final KpiRemoteDataSource remoteDataSource;

  KpiRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<KpiModel>> getKpis() async {
    final dtos = await remoteDataSource.getKpis();
    return dtos.map((dto) => KpiModel.fromDto(dto)).toList();
  }
}
