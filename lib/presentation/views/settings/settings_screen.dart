import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/settings_view_model.dart';
import '../../../core/constants/app_strings.dart';

/// Pantalla de configuración
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SettingsViewModel()..loadSettings(),
      child: const _SettingsContent(),
    );
  }
}

class _SettingsContent extends StatelessWidget {
  const _SettingsContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.settingsTitle),
      ),
      body: Consumer<SettingsViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildTextField(
                  context,
                  label: AppStrings.analystLabel,
                  value: viewModel.analystName,
                  onChanged: viewModel.updateAnalystName,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  context,
                  label: AppStrings.branchLabel,
                  value: viewModel.branch,
                  onChanged: viewModel.updateBranch,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  context,
                  label: AppStrings.cityLabel,
                  value: viewModel.city,
                  onChanged: viewModel.updateCity,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  context,
                  label: AppStrings.companyLabel,
                  value: viewModel.companyName,
                  onChanged: viewModel.updateCompanyName,
                ),
                const SizedBox(height: 16),
                _buildNumberField(
                  context,
                  label: AppStrings.thresholdLabel,
                  value: viewModel.threshold,
                  onChanged: viewModel.updateThreshold,
                ),
                const SizedBox(height: 16),
                _buildNumberField(
                  context,
                  label: AppStrings.lastRoiLabel,
                  value: viewModel.lastRoiNumber.toDouble(),
                  isInteger: true,
                  onChanged: (value) => viewModel.updateLastRoiNumberField(value.toInt()),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  icon: const Icon(Icons.save),
                  label: const Text('Guardar configuración'),
                  onPressed: viewModel.saveSettings,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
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

  Widget _buildTextField(
    BuildContext context, {
    required String label,
    required String value,
    required ValueChanged<String> onChanged,
  }) {
    return TextField(
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        filled: true,
      ),
      controller: TextEditingController(text: value)..selection = TextSelection.fromPosition(TextPosition(offset: value.length)),
      onChanged: onChanged,
    );
  }

  Widget _buildNumberField(
    BuildContext context, {
    required String label,
    required double value,
    required ValueChanged<double> onChanged,
    bool isInteger = false,
  }) {
    return TextField(
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        filled: true,
      ),
      keyboardType: isInteger ? TextInputType.number : const TextInputType.numberWithOptions(decimal: true),
      controller: TextEditingController(text: value.toString())..selection = TextSelection.fromPosition(TextPosition(offset: value.toString().length)),
      onChanged: (text) {
        final parsed = double.tryParse(text);
        if (parsed != null) {
          onChanged(parsed);
        }
      },
    );
  }
}
