import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/preview_rai_view_model.dart';
import '../../../core/constants/app_strings.dart';

/// Pantalla para vista previa de RAI
class PreviewRaiScreen extends StatelessWidget {
  const PreviewRaiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => PreviewRaiViewModel(),
      child: const _PreviewRaiContent(),
    );
  }
}

class _PreviewRaiContent extends StatelessWidget {
  const _PreviewRaiContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.previewRaiTitle),
      ),
      body: Consumer<PreviewRaiViewModel>(
        builder: (context, viewModel, child) {
          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (viewModel.dailyRaiRecord != null) ...[
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'RAI Diario',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 16),
                          _buildPreviewRow(context, 'Contrato', viewModel.dailyRaiRecord!.contrato),
                          _buildPreviewRow(context, 'Cliente', viewModel.dailyRaiRecord!.cliente),
                          _buildPreviewRow(context, 'Documento', viewModel.dailyRaiRecord!.documento),
                          _buildPreviewRow(context, 'Monto', '\$${viewModel.dailyRaiRecord!.monto.toStringAsFixed(0)}'),
                          _buildPreviewRow(context, 'ROI', viewModel.dailyRaiRecord!.roiNumber.toString()),
                        ],
                      ),
                    ),
                  ),
                ] else if (viewModel.monthlyRaiRecord != null) ...[
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'RAI Mensual',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 16),
                          _buildPreviewRow(context, 'Cliente', viewModel.monthlyRaiRecord!.cliente),
                          _buildPreviewRow(context, 'Documento', viewModel.monthlyRaiRecord!.documento),
                          _buildPreviewRow(context, 'Periodo', viewModel.monthlyRaiRecord!.periodo),
                          _buildPreviewRow(context, 'Monto Total', '\$${viewModel.monthlyRaiRecord!.montoTotal.toStringAsFixed(0)}'),
                          _buildPreviewRow(context, 'ROI', viewModel.monthlyRaiRecord!.roiNumber.toString()),
                          _buildPreviewRow(context, 'Contratos', viewModel.monthlyRaiRecord!.contratos.length.toString()),
                        ],
                      ),
                    ),
                  ),
                ] else
                  Center(
                    child: Text(
                      'No hay datos para vista previa',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: Colors.grey,
                          ),
                    ),
                  ),
                const SizedBox(height: 24),
                if (viewModel.dailyRaiRecord != null || viewModel.monthlyRaiRecord != null) ...[
                  if (viewModel.isLoading)
                    const Center(child: CircularProgressIndicator())
                  else ...[
                    ElevatedButton.icon(
                      icon: const Icon(Icons.check),
                      label: const Text(AppStrings.confirmGeneration),
                      onPressed: viewModel.confirmGeneration,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            icon: const Icon(Icons.visibility),
                            label: const Text('Vista previa PDF'),
                            onPressed: viewModel.generatedPdfPath != null ? viewModel.previewPdf : null,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton.icon(
                            icon: const Icon(Icons.share),
                            label: const Text('Compartir'),
                            onPressed: viewModel.generatedPdfPath != null ? viewModel.sharePdf : null,
                          ),
                        ),
                      ],
                    ),
                  ],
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

  Widget _buildPreviewRow(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$label:',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}
