import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musaned_control_pannel/models/app_version.dart';

class AppVersionService extends StateNotifier<AppVersion> {
  AppVersionService() : super(const AppVersion(versionNumber: 1, forceUpdate: false));

  void updateVersion(int versionNumber, bool forceUpdate) {
    state = AppVersion(versionNumber: versionNumber, forceUpdate: forceUpdate);
  }

  void toggleForceUpdate() {
    state = state.copyWith(forceUpdate: !state.forceUpdate);
  }

  Future<void> updateVersionAPI(int versionNumber, bool forceUpdate) async {
    // TODO: Implement API call to update version
    // Example API call:
    // await dio.post('/api/version', data: {
    //   'versionNumber': versionNumber,
    //   'forceUpdate': forceUpdate,
    // });

    // Update local state after successful API call
    updateVersion(versionNumber, forceUpdate);
  }
}

final appVersionProvider = StateNotifierProvider<AppVersionService, AppVersion>((ref) => AppVersionService());
