import 'package:flutter/material.dart';
import '../../../app/app_colors.dart';
import '../views/bundles/bundles_viewmodel.dart';

class FilterChipRow extends StatelessWidget {
  final FilterType selected;
  final ValueChanged<FilterType> onSelected;

  const FilterChipRow(
      {super.key, required this.selected, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      _Chip(
          label: 'All',
          type: FilterType.all,
          selected: selected,
          onTap: onSelected),
      const SizedBox(width: 8),
      _Chip(
          label: 'Standard',
          type: FilterType.standard,
          selected: selected,
          onTap: onSelected),
      const SizedBox(width: 8),
      _Chip(
          label: 'Unlimited',
          type: FilterType.unlimited,
          selected: selected,
          onTap: onSelected),
    ]);
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final FilterType type;
  final FilterType selected;
  final ValueChanged<FilterType> onTap;

  const _Chip(
      {required this.label,
      required this.type,
      required this.selected,
      required this.onTap});

  bool get isActive => selected == type;

  @override
  Widget build(BuildContext context) {
    if (isActive) {
      // Gradient background for active chip
      return GestureDetector(
        onTap: () => onTap(type),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(label,
              style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.white)),
        ),
      );
    }
    // Inactive chip
    return GestureDetector(
      onTap: () => onTap(type),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFD0D0D0)),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(label,
            style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppColors.textDark)),
      ),
    );
  }
}
