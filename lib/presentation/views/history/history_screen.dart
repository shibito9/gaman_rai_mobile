import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/history_view_model.dart';
import '../../../core/constants/app_strings.dart';

/// Pantalla de historial de reportes
class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HistoryViewModel()..loadHistory(),
      child: const _HistoryContent(),
    );
  }
}

class _HistoryContent extends StatelessWidget {
  const _HistoryContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.historyTitle),
      ),
      body: Consumer<HistoryViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return RefreshIndicator(
            onRefresh: viewModel.loadHistory,
            child: viewModel.history.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.history,
                          size: 64,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          AppStrings.noReports,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: Colors.grey,
                              ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: viewModel.history.length,
                    itemBuilder: (context, index) {
                      final record = viewModel.history[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          leading: Icon(
                            record['type'] == 'daily' ? Icons.today : Icons.calendar_month,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                          title: Text(record['client'] ?? 'Sin cliente'),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('ROI: ${record['roi_number'] ?? 'N/A'}'),
                              if (record['period'] != null)
                                Text('Periodo: ${record['period']}'),
                              Text(
                                'Generado: ${record['generated_at'] ?? 'N/A'}',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                          trailing: record['amount'] != null
                              ? Text(
                                  '\$${(record['amount'] as num).toStringAsFixed(0)}',
                                  style: Theme.of(context).textTheme.titleSmall,
                                )
                              : null,
                        ),
                      );
                    },
                  ),
          );
        },
      ),
    );
  }
}
