import 'package:flutter/material.dart';
import '../../../app/app_colors.dart';
import '../../../models/bundle.dart';

class BundleCard extends StatelessWidget {
  final Bundle bundle;
  final int quantity;
  final bool isSelected;
  final VoidCallback onAdd;
  final VoidCallback onRemove;
  final VoidCallback onDeleteAll;

  const BundleCard({
    super.key,
    required this.bundle,
    required this.quantity,
    required this.isSelected,
    required this.onAdd,
    required this.onRemove,
    required this.onDeleteAll,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isSelected ? null : onAdd,
      child: isSelected
          ? _GradientBorderWrapper(
              child: _CardContent(
              bundle: bundle,
              quantity: quantity,
              isSelected: true,
              onAdd: onAdd,
              onRemove: onRemove,
              onDeleteAll: onDeleteAll,
            ))
          : _CardContent(
              bundle: bundle,
              quantity: quantity,
              isSelected: false,
              onAdd: onAdd,
              onRemove: onRemove,
              onDeleteAll: onDeleteAll,
            ),
    );
  }
}

/// Wraps child with a 1.5px gradient border using CustomPaint
class _GradientBorderWrapper extends StatelessWidget {
  final Widget child;
  const _GradientBorderWrapper({required this.child});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _GradientBorderPainter(),
      child: child,
    );
  }
}

class _GradientBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rRect = RRect.fromRectAndRadius(rect, const Radius.circular(12));
    final paint = Paint()
      ..shader = const LinearGradient(
        colors: [AppColors.gradientStart, AppColors.gradientEnd],
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ).createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8;
    canvas.drawRRect(rRect, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _CardContent extends StatelessWidget {
  final Bundle bundle;
  final int quantity;
  final bool isSelected;
  final VoidCallback onAdd;
  final VoidCallback onRemove;
  final VoidCallback onDeleteAll;

  const _CardContent({
    required this.bundle,
    required this.quantity,
    required this.isSelected,
    required this.onAdd,
    required this.onRemove,
    required this.onDeleteAll,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            bundle.dataLabel,
            style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.textDark),
          ),
          const SizedBox(height: 2),
          Text('Valid for:',
              style: TextStyle(fontSize: 10, color: Colors.grey[500])),
          Text(bundle.validLabel,
              style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textDark)),
          const Spacer(),
          // Divider line
          Container(height: 0.5, color: AppColors.divider),
          const SizedBox(height: 6),
          if (!isSelected)
            // Price with gradient shader
            ShaderMask(
              shaderCallback: (b) => AppColors.primaryGradient.createShader(b),
              child: Text(
                bundle.priceLabel,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w700),
              ),
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShaderMask(
                  shaderCallback: (b) =>
                      AppColors.primaryGradient.createShader(b),
                  child: Text(
                    bundle.priceLabel,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    _MiniBtn(icon: Icons.remove, onTap: onRemove),
                    const SizedBox(width: 3),
                    Text('x$quantity',
                        style: const TextStyle(
                            fontSize: 11, fontWeight: FontWeight.w700)),
                    const SizedBox(width: 3),
                    _MiniBtn(icon: Icons.add, onTap: onAdd),
                    const SizedBox(width: 4),
                    GestureDetector(
                      onTap: onDeleteAll,
                      child: const Icon(Icons.close,
                          size: 13, color: Colors.redAccent),
                    ),
                  ],
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _MiniBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _MiniBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 18,
        height: 18,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.gradientEnd),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Icon(icon, size: 11, color: AppColors.gradientEnd),
      ),
    );
  }
}
