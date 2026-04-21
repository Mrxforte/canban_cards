import '../../core/constants/app_constants.dart';
import '../../core/network/network_client.dart';
import '../dto/task_dto.dart';

abstract class TaskRemoteDataSource {
  Future<List<TaskDto>> fetchTasks();
  Future<void> updateTaskField(
    int taskId,
    String fieldName,
    dynamic fieldValue,
  );
}

class TaskRemoteDataSourceImpl implements TaskRemoteDataSource {
  final NetworkClient client;

  TaskRemoteDataSourceImpl(this.client);

  @override
  Future<List<TaskDto>> fetchTasks() async {
    final data = {
      'period_start': AppConstants.periodStart,
      'period_end': AppConstants.periodEnd,
      'period_key': AppConstants.periodKey,
      'requested_mo_id': AppConstants.requestedMoId,
      'behaviour_key': AppConstants.behaviourKey,
      'with_result': AppConstants.withResult,
      'response_fields': AppConstants.responseFields,
      'auth_user_id': AppConstants.authUserId,
    };

    final response = await client.post('/indicators/get_mo_indicators', data);
    final indicators = response['indicators'] as List;
    return indicators.map((json) => TaskDto.fromJson(json)).toList();
  }

  @override
  Future<void> updateTaskField(
    int taskId,
    String fieldName,
    dynamic fieldValue,
  ) async {
    final data = {
      'indicator_to_mo_id': taskId,
      'field_name': fieldName,
      'field_value': fieldValue,
      'auth_user_id': AppConstants.authUserId,
    };

    await client.post('/indicators/save_indicator_instance_field', data);
  }
}
