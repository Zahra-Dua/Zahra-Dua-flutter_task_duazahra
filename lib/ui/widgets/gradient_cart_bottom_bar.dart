import 'package:flutter/material.dart';
import '../../../app/app_colors.dart';
import '../../../models/bundle.dart';
import '../../../services/cart_service.dart';

class GradientCartBottomBar extends StatelessWidget {
  final CartService cartService;
  final double totalPrice;
  final Function(Bundle) onAdd;
  final Function(Bundle) onRemove;
  final Function(Bundle) onDelete;
  final VoidCallback onCheckout;

  const GradientCartBottomBar({
    super.key,
    required this.cartService,
    required this.totalPrice,
    required this.onAdd,
    required this.onRemove,
    required this.onDelete,
    required this.onCheckout,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: cartService,
      builder: (context, _) {
        final items = cartService.items;
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.12),
                  blurRadius: 16,
                  offset: const Offset(0, -4)),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ── ITEMS LIST ──
              ...items.map((item) => Padding(
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                    child: Row(children: [
                      // Gradient price text
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ShaderMask(
                              shaderCallback: (b) =>
                                  AppColors.primaryGradient.createShader(b),
                              child: Text(
                                'USD ${item.bundle.price.toStringAsFixed(2)}',
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700),
                              ),
                            ),
                            Text(
                              item.bundle.shortLabel,
                              style: const TextStyle(
                                  fontSize: 11, color: AppColors.textGrey),
                            ),
                          ],
                        ),
                      ),

                      // Qty controls
                      Row(children: [
                        _SmallBtn(
                            icon: Icons.remove,
                            onTap: () => onRemove(item.bundle)),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Text(
                            'x${item.quantity}',
                            style: const TextStyle(
                                fontSize: 13, fontWeight: FontWeight.w700),
                          ),
                        ),
                        _SmallBtn(
                            icon: Icons.add, onTap: () => onAdd(item.bundle)),
                      ]),

                      const SizedBox(width: 10),

                      // Delete
                      GestureDetector(
                        onTap: () => onDelete(item.bundle),
                        child: const Icon(Icons.close,
                            size: 16, color: Colors.redAccent),
                      ),
                    ]),
                  )),

              const SizedBox(height: 10),

              // ── GRADIENT CHECKOUT BUTTON ──
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                child: GestureDetector(
                  onTap: onCheckout,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.blue.withOpacity(0.25),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Text(
                      'USD ${cartService.totalPrice.toStringAsFixed(2)} – CHECKOUT',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.4),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SmallBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _SmallBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 22,
        height: 22,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.gradientEnd),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Icon(icon, size: 14, color: AppColors.gradientEnd),
      ),
    );
  }
}
