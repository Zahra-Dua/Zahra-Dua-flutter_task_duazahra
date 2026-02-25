import 'package:flutter/material.dart';
import '../../../app/app_colors.dart';
import '../../../models/bundle.dart';

class RegionalPlanCard extends StatelessWidget {
  final RegionalPlan plan;
  const RegionalPlanCard({super.key, required this.plan});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min, // ✅ Spacer hataya, min size use karo
        children: [
          Text(
            plan.name,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              _InfoCol(label: 'Data:', value: plan.dataLabel),
              const SizedBox(width: 14),
              _InfoCol(
                label: 'Valid for:',
                value: '${plan.validDays} day${plan.validDays > 1 ? 's' : ''}',
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              const Icon(Icons.public, size: 12, color: AppColors.blue),
              const SizedBox(width: 3),
              Expanded(
                child: Text(
                  '${plan.supportedCountries} Supported Countries',
                  style: const TextStyle(fontSize: 11, color: AppColors.blue),
                  overflow: TextOverflow.ellipsis, // ✅ Text overflow bhi handle
                ),
              ),
              const Icon(Icons.chevron_right, size: 14, color: AppColors.blue),
            ],
          ),
          const SizedBox(height: 6),
          ShaderMask(
            shaderCallback: (b) => AppColors.primaryGradient.createShader(b),
            child: Text(
              plan.priceLabel,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoCol extends StatelessWidget {
  final String label, value;
  const _InfoCol({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(fontSize: 10, color: AppColors.textGrey)),
        Text(value,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
      ],
    );
  }
}
