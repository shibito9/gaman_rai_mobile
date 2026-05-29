import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/monthly_rai_view_model.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_routes.dart';

/// Pantalla para procesar RAI continuo/mensual
class MonthlyRaiScreen extends StatelessWidget {
  const MonthlyRaiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MonthlyRaiViewModel(),
      child: const _MonthlyRaiContent(),
    );
  }
}

class _MonthlyRaiContent extends StatelessWidget {
  const _MonthlyRaiContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.monthlyRaiTitle),
      ),
      body: Consumer<MonthlyRaiViewModel>(
        builder: (context, viewModel, child) {
          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          AppStrings.monthlyRaiDescription,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                if (viewModel.isLoading)
                  const Center(child: CircularProgressIndicator())
                else ...[
                  ElevatedButton.icon(
                    icon: const Icon(Icons.play_arrow),
                    label: const Text(AppStrings.importProcessButton),
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.importExcel);
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    AppStrings.pendingResults,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: viewModel.monthlyRaiRecords.isEmpty
                        ? Center(
                            child: Text(
                              'No hay resultados pendientes',
                              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    color: Colors.grey,
                                  ),
                            ),
                          )
                        : ListView.builder(
                            itemCount: viewModel.monthlyRaiRecords.length,
                            itemBuilder: (context, index) {
                              final record = viewModel.monthlyRaiRecords[index];
                              return Card(
                                child: ListTile(
                                  title: Text(record.cliente),
                                  subtitle: Text('${record.documento} - ${record.periodo}'),
                                  trailing: Text(
                                    '\$${record.montoTotal.toStringAsFixed(0)}',
                                    style: Theme.of(context).textTheme.titleSmall,
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
                if (viewModel.errorMessage != null) ...[
                  const SizedBox(height: 16),
                  Card(
                    color: Theme.of(context).colorScheme.errorContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          Icon(
                            Icons.error_outline,
                            color: Theme.of(context).colorScheme.error,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              viewModel.errorMessage!,
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.onErrorContainer,
                              ),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: viewModel.clearError,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}
