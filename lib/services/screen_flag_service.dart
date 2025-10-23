import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musaned_control_pannel/models/screen_flag.dart';

class ScreenFlagService extends StateNotifier<List<ScreenFlag>> {
  ScreenFlagService() : super([]) {
    _loadInitialData();
  }

  void _loadInitialData() {
    state = [
      ScreenFlag(
        id: '1',
        screenName: 'Home Screen',
        description: 'Main home screen with new design',
        useNewScreen: true,
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      ),
      ScreenFlag(
        id: '2',
        screenName: 'Profile Screen',
        description: 'User profile screen with enhanced UI',
        useNewScreen: false,
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      ),
      ScreenFlag(
        id: '3',
        screenName: 'Settings Screen',
        description: 'App settings with new layout',
        useNewScreen: true,
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      ),
    ];
  }

  void addScreenFlag(ScreenFlag flag) {
    state = [...state, flag];
  }

  void updateScreenFlag(String id, ScreenFlag updatedFlag) {
    state = state.map((flag) => flag.id == id ? updatedFlag : flag).toList();
  }

  void deleteScreenFlag(String id) {
    state = state.where((flag) => flag.id != id).toList();
  }

  void toggleScreenFlag(String id) {
    state = state.map((flag) {
      if (flag.id == id) {
        return flag.copyWith(useNewScreen: !flag.useNewScreen, updatedAt: DateTime.now());
      }
      return flag;
    }).toList();
  }

  ScreenFlag? getScreenFlag(String id) {
    try {
      return state.firstWhere((flag) => flag.id == id);
    } catch (e) {
      return null;
    }
  }
}

final screenFlagProvider = StateNotifierProvider<ScreenFlagService, List<ScreenFlag>>((ref) => ScreenFlagService());
