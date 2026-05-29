import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/import_excel_view_model.dart';
import '../../../core/constants/app_strings.dart';

/// Pantalla para importar archivos Excel
class ImportExcelScreen extends StatelessWidget {
  const ImportExcelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ImportExcelViewModel(),
      child: const _ImportExcelContent(),
    );
  }
}

class _ImportExcelContent extends StatelessWidget {
  const _ImportExcelContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.importExcelTitle),
      ),
      body: Consumer<ImportExcelViewModel>(
        builder: (context, viewModel, child) {
          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (viewModel.isLoading)
                  const Center(child: CircularProgressIndicator())
                else
                  Column(
                    children: [
                      ElevatedButton.icon(
                        icon: const Icon(Icons.upload_file),
                        label: const Text(AppStrings.selectFileButton),
                        onPressed: viewModel.pickAndImportExcel,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                      ),
                      const SizedBox(height: 24),
                      if (viewModel.selectedFileName != null) ...[
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Archivo seleccionado:',
                                  style: Theme.of(context).textTheme.titleSmall,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  viewModel.selectedFileName!,
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'Registros leídos: ${viewModel.totalContracts}',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                                if (viewModel.missingColumns.isNotEmpty) ...[
                                  const SizedBox(height: 8),
                                  Text(
                                    '${AppStrings.columnErrors}:',
                                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                          color: Theme.of(context).colorScheme.error,
                                        ),
                                  ),
                                  const SizedBox(height: 4),
                                  ...viewModel.missingColumns.map(
                                    (column) => Text(
                                      '• $column',
                                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                            color: Theme.of(context).colorScheme.error,
                                          ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        OutlinedButton.icon(
                          icon: const Icon(Icons.clear),
                          label: const Text('Limpiar selección'),
                          onPressed: viewModel.clearSelection,
                        ),
                      ] else
                        Text(
                          AppStrings.noFileSelected,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: Colors.grey,
                              ),
                        ),
                    ],
                  ),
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
