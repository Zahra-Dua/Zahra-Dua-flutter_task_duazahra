import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '../../../app/app.locator.dart';
import '../../../app/app.router.dart';

class StartupViewModel extends BaseViewModel {
  final _nav = locator<NavigationService>();

  Future<void> runStartupLogic() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    _nav.replaceWithBundlesView();
  }
}
