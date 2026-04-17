import 'package:flutter/material.dart';

class FilterChipsWidget extends StatelessWidget {
  final String selectedType;
  final Function(String) onTypeChanged;

  const FilterChipsWidget({
    super.key,
    required this.selectedType,
    required this.onTypeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          FilterChip(
            label: const Text('Emailed'),
            selected: selectedType == 'emailed',
            onSelected: (_) => onTypeChanged('emailed'),
          ),
          const SizedBox(width: 8),
          FilterChip(
            label: const Text('Shared'),
            selected: selectedType == 'shared',
            onSelected: (_) => onTypeChanged('shared'),
          ),
          const SizedBox(width: 8),
          FilterChip(
            label: const Text('Viewed'),
            selected: selectedType == 'viewed',
            onSelected: (_) => onTypeChanged('viewed'),
          ),
        ],
      ),
    );
  }
}
