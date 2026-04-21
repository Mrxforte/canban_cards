import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/kpi_view_model.dart';
import '../../di/injection_container.dart';
import '../../data/models/kpi_model.dart';

class KpiDashboardPage extends StatelessWidget {
  const KpiDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => KpiViewModel(getKpis: sl())..fetchKpis(),
      child: Scaffold(
        appBar: AppBar(title: const Text('KPI Dashboard')),
        body: Consumer<KpiViewModel>(
          builder: (context, viewModel, child) {
            if (viewModel.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (viewModel.error != null) {
              return Center(child: Text('Error: ${viewModel.error}'));
            }
            return GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.5,
              ),
              itemCount: viewModel.kpis.length,
              itemBuilder: (context, index) {
                final kpi = viewModel.kpis[index];
                return KpiCard(kpi: kpi);
              },
            );
          },
        ),
      ),
    );
  }
}

class KpiCard extends StatelessWidget {
  final KpiModel kpi;

  const KpiCard({super.key, required this.kpi});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              kpi.name,
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              '${kpi.value} ${kpi.unit}',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
