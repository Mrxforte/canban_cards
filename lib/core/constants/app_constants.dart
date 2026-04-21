class AppConstants {
  static const String baseUrl = 'https://api.dev.kpi-drive.ru/_api';
  static const String bearerToken = '5c3964b8e3ee4755f2cc0febb851e2f8';
  static const int authUserId = 40;
  static const String periodStart = '2026-04-01';
  static const String periodEnd = '2026-04-30';
  static const String periodKey = 'month';
  static const int requestedMoId = 42;
  static const String behaviourKey = 'task,kpi_task';
  static const bool withResult = false;
  static const String responseFields =
      'name,indicator_to_mo_id,parent_id,order';
}
