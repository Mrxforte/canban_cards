import 'package:flutter/material.dart';
import '../../domain/usecases/get_kpis.dart';
import '../../data/models/kpi_model.dart';

class KpiViewModel extends ChangeNotifier {
  final GetKpis getKpis;

  KpiViewModel({required this.getKpis});

  List<KpiModel> _kpis = [];
  bool _isLoading = false;
  String? _error;

  List<KpiModel> get kpis => _kpis;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchKpis() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _kpis = await getKpis();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
