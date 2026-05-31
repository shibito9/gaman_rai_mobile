import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/preview_rai_view_model.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/date_formatter.dart';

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

class _PreviewRaiContent extends StatefulWidget {
  const _PreviewRaiContent();

  @override
  State<_PreviewRaiContent> createState() => _PreviewRaiContentState();
}

class _PreviewRaiContentState extends State<_PreviewRaiContent> {
  bool _hasLoadedData = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_hasLoadedData) {
      _hasLoadedData = true;
      // Cargar datos desde argumentos de navegación después del build
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final args = ModalRoute.of(context)?.settings.arguments;
        if (args != null) {
          final viewModel = context.read<PreviewRaiViewModel>();
          if (args is Map && args['dailyRai'] != null) {
            viewModel.loadDailyRai(args['dailyRai'] as dynamic);
          } else if (args is Map && args['monthlyRai'] != null) {
            viewModel.loadMonthlyRai(args['monthlyRai'] as dynamic);
          }
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vista previa RAI'),
      ),
      body: Consumer<PreviewRaiViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.dailyRaiRecord == null && viewModel.monthlyRaiRecord == null) {
            return const Center(
              child: Text('No hay datos para vista previa'),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (viewModel.isDaily) ...[
                  _buildDailyRaiPreview(context, viewModel),
                ] else if (viewModel.isMonthly) ...[
                  _buildMonthlyRaiPreview(context, viewModel),
                ],
                const SizedBox(height: 24),
                _buildConfirmationControls(context, viewModel),
                const SizedBox(height: 24),
                _buildConfirmButton(context, viewModel),
                const SizedBox(height: 16),
                if (viewModel.generatedPdfPath != null) ...[
                  Card(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.picture_as_pdf,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'PDF generado',
                                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      viewModel.generatedPdfPath!.split('/').last,
                                      style: Theme.of(context).textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton.icon(
                                  icon: const Icon(Icons.visibility),
                                  label: const Text('Vista previa PDF'),
                                  onPressed: () async {
                                    await viewModel.previewPdf();
                                    if (!context.mounted) return;
                                    if (viewModel.errorMessage != null) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(viewModel.errorMessage!),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    }
                                  },
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: OutlinedButton.icon(
                                  icon: const Icon(Icons.share),
                                  label: const Text('Compartir PDF'),
                                  onPressed: () async {
                                    await viewModel.sharePdf();
                                    if (!context.mounted) return;
                                    if (viewModel.errorMessage != null) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(viewModel.errorMessage!),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    }
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
                if (viewModel.errorMessage != null) ...[
                  const SizedBox(height: 16),
                  _buildErrorCard(context, viewModel),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDailyRaiPreview(BuildContext context, PreviewRaiViewModel viewModel) {
    final record = viewModel.dailyRaiRecord!;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'RAI Diario',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            _buildPreviewRow(context, 'ROI N°', record.roiNumber.toString()),
            _buildPreviewRow(context, 'Contrato', record.contrato),
            _buildPreviewRow(context, 'Cliente', record.cliente),
            _buildPreviewRow(context, 'Documento', record.documento),
            _buildPreviewRow(context, 'Fecha operación', DateFormatter.formatDate(record.fechaOperacion)),
            _buildPreviewRow(context, 'Monto', CurrencyFormatter.formatCurrency(record.monto)),
            _buildPreviewRow(context, 'Ciudad', record.ciudad),
            _buildPreviewRow(context, 'Joyería', record.joyeria),
            _buildPreviewRow(context, 'Descripción operación', record.descripcionOperacion),
            _buildPreviewRow(context, 'Descripción joyas', record.descripcionJoyas),
            if (record.observaciones != null && record.observaciones!.isNotEmpty)
              _buildPreviewRow(context, 'Observaciones', record.observaciones!),
          ],
        ),
      ),
    );
  }

  Widget _buildMonthlyRaiPreview(BuildContext context, PreviewRaiViewModel viewModel) {
    final record = viewModel.monthlyRaiRecord!;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'RAI Continuo/Mensual',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            _buildPreviewRow(context, 'ROI N°', record.roiNumber.toString()),
            _buildPreviewRow(context, 'Cliente', record.cliente),
            _buildPreviewRow(context, 'Documento', record.documento),
            _buildPreviewRow(context, 'Periodo', record.periodo),
            _buildPreviewRow(context, 'Contratos', record.contratosTexto),
            _buildPreviewRow(context, 'Fechas', record.fechasTexto),
            _buildPreviewRow(context, 'Monto total', CurrencyFormatter.formatCurrency(record.montoTotal)),
            _buildPreviewRow(context, 'Ciudad', record.ciudad),
            _buildPreviewRow(context, 'Joyería', record.joyeria),
            _buildPreviewRow(context, 'Descripción joyas', record.descripcionJoyas),
            if (record.observaciones != null && record.observaciones!.isNotEmpty)
              _buildPreviewRow(context, 'Observaciones', record.observaciones!),
          ],
        ),
      ),
    );
  }

  Widget _buildConfirmationControls(BuildContext context, PreviewRaiViewModel viewModel) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Confirmación de datos',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            // Cliente frecuente
            Text(
              'Cliente frecuente:',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: RadioListTile<String>(
                    title: const Text('Nuevo'),
                    value: 'Nuevo',
                    groupValue: viewModel.clienteFrecuente,
                    onChanged: (value) {
                      viewModel.setClienteFrecuente(value!);
                    },
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
                Expanded(
                  child: RadioListTile<String>(
                    title: const Text('Frecuente'),
                    value: 'Frecuente',
                    groupValue: viewModel.clienteFrecuente,
                    onChanged: (value) {
                      viewModel.setClienteFrecuente(value!);
                    },
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Operaciones vigentes
            Text(
              'Operaciones vigentes:',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: RadioListTile<String>(
                    title: const Text('SI'),
                    value: 'SI',
                    groupValue: viewModel.operacionesVigentes,
                    onChanged: (value) {
                      viewModel.setOperacionesVigentes(value!);
                    },
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
                Expanded(
                  child: RadioListTile<String>(
                    title: const Text('NO'),
                    value: 'NO',
                    groupValue: viewModel.operacionesVigentes,
                    onChanged: (value) {
                      viewModel.setOperacionesVigentes(value!);
                    },
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConfirmButton(BuildContext context, PreviewRaiViewModel viewModel) {
    return ElevatedButton.icon(
      icon: viewModel.isGeneratingPdf
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white,
              ),
            )
          : const Icon(Icons.check),
      label: Text(viewModel.isGeneratingPdf ? 'Generando PDF...' : 'Confirmar y generar PDF'),
      onPressed: viewModel.isGeneratingPdf
          ? null
          : () async {
              if (viewModel.isDaily) {
                final pdfPath = await viewModel.confirmAndGenerateDailyPdf();
                if (!context.mounted) return;
                
                if (pdfPath != null) {
                  final fileName = pdfPath.split('/').last;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('PDF generado y guardado en historial: $fileName'),
                      duration: const Duration(seconds: 3),
                    ),
                  );
                } else if (viewModel.errorMessage != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(viewModel.errorMessage!),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              } else {
                // RAI mensual - no implementado todavía
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Generación de PDF mensual pendiente de implementar.'),
                  ),
                );
              }
            },
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
      ),
    );
  }

  Widget _buildErrorCard(BuildContext context, PreviewRaiViewModel viewModel) {
    return Card(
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
    );
  }

  Widget _buildPreviewRow(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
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
