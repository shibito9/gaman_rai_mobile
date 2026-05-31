import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/daily_rai_view_model.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/utils/currency_formatter.dart';

/// Pantalla para procesar RAI diario
class DailyRaiScreen extends StatelessWidget {
  const DailyRaiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => DailyRaiViewModel(),
      child: const _DailyRaiContent(),
    );
  }
}

class _DailyRaiContent extends StatelessWidget {
  const _DailyRaiContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.dailyRaiTitle),
      ),
      body: Consumer<DailyRaiViewModel>(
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
                          'Importa un archivo XLSX para detectar contratos iguales o superiores a \$7.000.000.',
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
                    icon: const Icon(Icons.upload_file),
                    label: const Text('Importar y procesar XLSX'),
                    onPressed: viewModel.importAndProcessDailyRai,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                  const SizedBox(height: 24),
                  if (viewModel.hasImportedFile) ...[
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Archivo seleccionado: ${viewModel.selectedFileName}',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Registros leídos: ${viewModel.totalRows}',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'RAIS diarios encontrados: ${viewModel.totalCandidates}',
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                  Text(
                    'Resultados:',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: viewModel.hasCandidates
                        ? ListView.builder(
                            itemCount: viewModel.dailyCandidates.length,
                            itemBuilder: (context, index) {
                              final record = viewModel.dailyCandidates[index];
                              return Card(
                                child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'ROI N° ${record.roiNumber}',
                                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                              fontWeight: FontWeight.bold,
                                            ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text('Contrato: ${record.contrato}'),
                                      Text('Cliente: ${record.cliente}'),
                                      Text('Documento: ${record.documento}'),
                                      Text('Monto: ${CurrencyFormatter.formatCurrency(record.monto)}'),
                                      Text('Fecha: ${DateFormatter.formatDate(record.fechaOperacion).isNotEmpty ? DateFormatter.formatDate(record.fechaOperacion) : 'N/A'}'),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Joyas: ${record.descripcionJoyas}',
                                        style: Theme.of(context).textTheme.bodySmall,
                                      ),
                                      const SizedBox(height: 12),
                                      OutlinedButton.icon(
                                        icon: const Icon(Icons.visibility),
                                        label: const Text('Vista previa'),
                                        onPressed: () {
                                          Navigator.pushNamed(
                                            context,
                                            AppRoutes.previewRai,
                                            arguments: {'dailyRai': record},
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          )
                        : viewModel.hasImportedFile
                            ? Center(
                                child: Text(
                                  'No se encontraron contratos que cumplan el criterio.',
                                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                        color: Colors.grey,
                                      ),
                                ),
                              )
                            : Center(
                                child: Text(
                                  'No hay resultados pendientes',
                                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                        color: Colors.grey,
                                      ),
                                ),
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
