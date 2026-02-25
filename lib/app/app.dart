import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';
import '../ui/views/startup/startup_view.dart';
import '../ui/views/bundles/bundles_view.dart';
import '../ui/views/cart/cart_view.dart';
import '../services/cart_service.dart';

@StackedApp(
  routes: [
    MaterialRoute(page: StartupView, initial: true),
    MaterialRoute(page: BundlesView),
    MaterialRoute(page: CartView),
  ],
  dependencies: [
    LazySingleton(classType: NavigationService),
    LazySingleton(classType: BottomSheetService),
    LazySingleton(classType: CartService),
  ],
)
class App {}
