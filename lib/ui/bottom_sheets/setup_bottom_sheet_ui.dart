import 'package:flutter_task_duazahra/app/app.locator.dart';
import 'package:flutter_task_duazahra/ui/bottom_sheets/cart_summary/cart_summary_sheet.dart';
import 'package:stacked_services/stacked_services.dart';

enum BottomSheetType { cartSummary }

void setupBottomSheetUi() {
  final bottomSheetService = locator<BottomSheetService>();
  final Map<BottomSheetType, SheetBuilder> builders = {
    BottomSheetType.cartSummary: (context, request, completer) =>
        CartSummarySheet(completer: completer, request: request),
  };
  bottomSheetService.setCustomSheetBuilders(builders);
}
