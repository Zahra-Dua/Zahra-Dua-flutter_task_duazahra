import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import '../../../app/app_colors.dart';
import 'bundles_viewmodel.dart';
import '../../widgets/bundle_card.dart';
import '../../widgets/filter_chip_row.dart';
import '../../widgets/regional_plan_card.dart';
import '../../widgets/gradient_cart_bottom_bar.dart';

class BundlesView extends StackedView<BundlesViewModel> {
  const BundlesView({super.key});

  @override
  Widget builder(BuildContext context, BundlesViewModel vm, Widget? child) {
    return Scaffold(
      backgroundColor: AppColors.bgLight,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              // ─── GRADIENT HEADER ───
              SliverAppBar(
                pinned: true,
                expandedHeight: 56,
                flexibleSpace: Container(
                  decoration: const BoxDecoration(
                    gradient: AppColors.headerGradient,
                  ),
                ),
                backgroundColor: Colors.transparent,
                elevation: 0,
                leading: const Padding(
                  padding: EdgeInsets.only(left: 8),
                  child:
                      Icon(Icons.arrow_back_ios, color: Colors.white, size: 18),
                ),
                title: const Text(
                  'Turkey',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                centerTitle: true,
                actions: [
                  GestureDetector(
                    onTap: vm.goToCart,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          const Icon(Icons.shopping_bag_outlined,
                              color: Colors.white, size: 24),
                          if (vm.cartCount > 0)
                            Positioned(
                              right: -4,
                              top: -4,
                              child: Container(
                                width: 16,
                                height: 16,
                                decoration: const BoxDecoration(
                                  color: Colors.redAccent,
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Text(
                                    '${vm.cartCount}',
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 9,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              // ─── SEARCH BAR ───
              SliverToBoxAdapter(
                child: Container(
                  color: Colors.white,
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 11),
                    decoration: BoxDecoration(
                      color: AppColors.searchBg,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(children: const [
                      Icon(Icons.search, color: AppColors.textGrey, size: 18),
                      SizedBox(width: 8),
                      Text('Where do you need internet?',
                          style: TextStyle(
                              color: AppColors.textGrey, fontSize: 14)),
                    ]),
                  ),
                ),
              ),

              // ─── COUNTRY TAG ───
              SliverToBoxAdapter(
                child: Container(
                  color: Colors.white,
                  padding: const EdgeInsets.fromLTRB(16, 2, 16, 10),
                  child: Row(children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.divider),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child:
                          Row(mainAxisSize: MainAxisSize.min, children: const [
                        Text('🇹🇷', style: TextStyle(fontSize: 16)),
                        SizedBox(width: 6),
                        Text('Turkey',
                            style: TextStyle(
                                fontSize: 13, fontWeight: FontWeight.w500)),
                        SizedBox(width: 6),
                        Icon(Icons.close, size: 13, color: AppColors.textGrey),
                      ]),
                    ),
                  ]),
                ),
              ),

              // ─── FILTER CHIPS ───
              SliverToBoxAdapter(
                child: Container(
                  color: Colors.white,
                  padding: const EdgeInsets.fromLTRB(16, 2, 16, 14),
                  child: FilterChipRow(
                    selected: vm.selectedFilter,
                    onSelected: vm.setFilter,
                  ),
                ),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 8)),

              // ─── BUNDLES HEADER ───
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
                  child: Text(
                    '${vm.filteredBundles.length} Bundles Available for Turkey',
                    style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textDark),
                  ),
                ),
              ),

              // ─── BUNDLE GRID ───
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.82,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (ctx, i) {
                      final b = vm.filteredBundles[i];
                      return BundleCard(
                        bundle: b,
                        quantity: vm.quantityOf(b.id),
                        isSelected: vm.isInCart(b.id),
                        onAdd: () => vm.addToCart(b),
                        onRemove: () => vm.removeFromCart(b),
                        onDeleteAll: () => vm.removeAllOf(b),
                      );
                    },
                    childCount: vm.filteredBundles.length,
                  ),
                ),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 16)),

              // ─── REGIONAL PLANS HEADER ───
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
                  child: const Text(
                    'Regional & Global Plans Supporting Turkey',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textDark),
                  ),
                ),
              ),

              // ─── REGIONAL PLANS GRID ───
              // ✅ childAspectRatio fixed to 0.95 — price no longer cut off
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.95, // ✅ FIXED
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (ctx, i) => RegionalPlanCard(plan: vm.regionalPlans[i]),
                    childCount: vm.regionalPlans.length,
                  ),
                ),
              ),

              // ─── SUPPORT ───
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Need support?',
                          style: TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      Row(children: const [
                        Text('If you need help, contact us on ',
                            style: TextStyle(
                                fontSize: 13, color: AppColors.textGrey)),
                        Text('Whatsapp',
                            style: TextStyle(
                                fontSize: 13,
                                color: Color(0xFF25D366),
                                fontWeight: FontWeight.w600)),
                      ]),
                    ],
                  ),
                ),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 120)),
            ],
          ),

          // ─── CART BOTTOM BAR ───
          if (vm.cartCount > 0)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: GradientCartBottomBar(
                cartService: vm.cartService,
                totalPrice: vm.totalPrice,
                onAdd: vm.addToCart,
                onRemove: vm.removeFromCart,
                onDelete: vm.removeAllOf,
                onCheckout: vm.goToCart,
              ),
            ),
        ],
      ),
    );
  }

  @override
  BundlesViewModel viewModelBuilder(BuildContext context) => BundlesViewModel();
}
