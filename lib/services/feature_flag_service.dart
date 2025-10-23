import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musaned_control_pannel/models/feature_flag.dart';

class FeatureFlagService extends StateNotifier<List<FeatureFlag>> {
  FeatureFlagService() : super([]) {
    _loadInitialData();
  }

  void _loadInitialData() {
    state = [
      FeatureFlag(
        id: '1',
        name: 'Dark Mode',
        description: 'Enable dark theme for the app',
        isEnabled: true,
        priority: FeaturePriority.low,
        isKillSwitch: false,
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      ),
      FeatureFlag(
        id: '2',
        name: 'Push Notifications',
        description: 'Enable push notifications',
        isEnabled: false,
        priority: FeaturePriority.medium,
        isKillSwitch: true,
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      ),
      FeatureFlag(
        id: '3',
        name: 'Analytics',
        description: 'Enable analytics tracking',
        isEnabled: true,
        priority: FeaturePriority.high,
        isKillSwitch: true,
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      ),
      FeatureFlag(
        id: '4',
        name: 'Payment Processing',
        description: 'Enable in-app purchases and payments',
        isEnabled: true,
        priority: FeaturePriority.critical,
        isKillSwitch: true,
        emergencyDescription: 'Critical payment feature - disable only in extreme emergencies',
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      ),
      FeatureFlag(
        id: '5',
        name: 'Social Features',
        description: 'Enable social sharing and user interactions',
        isEnabled: true,
        priority: FeaturePriority.medium,
        isKillSwitch: true,
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      ),
    ];
  }

  void addFeatureFlag(FeatureFlag flag) {
    state = [...state, flag];
  }

  void updateFeatureFlag(String id, FeatureFlag updatedFlag) {
    state = state.map((flag) => flag.id == id ? updatedFlag : flag).toList();
  }

  void deleteFeatureFlag(String id) {
    state = state.where((flag) => flag.id != id).toList();
  }

  void toggleFeatureFlag(String id) {
    state = state.map((flag) {
      if (flag.id == id) {
        return flag.copyWith(isEnabled: !flag.isEnabled, updatedAt: DateTime.now());
      }
      return flag;
    }).toList();
  }

  void emergencyKillFeature(String id, String reason) {
    state = state.map((flag) {
      if (flag.id == id && flag.isKillSwitch) {
        return flag.copyWith(isEnabled: false, status: FeatureStatus.emergencyDisabled, emergencyDescription: reason, updatedAt: DateTime.now());
      }
      return flag;
    }).toList();
  }

  void emergencyRestoreFeature(String id) {
    state = state.map((flag) {
      if (flag.id == id) {
        return flag.copyWith(status: FeatureStatus.active, emergencyDescription: null, updatedAt: DateTime.now());
      }
      return flag;
    }).toList();
  }

  void setFeaturePriority(String id, FeaturePriority priority) {
    state = state.map((flag) {
      if (flag.id == id) {
        return flag.copyWith(priority: priority, updatedAt: DateTime.now());
      }
      return flag;
    }).toList();
  }

  void setFeatureStatus(String id, FeatureStatus status) {
    state = state.map((flag) {
      if (flag.id == id) {
        return flag.copyWith(status: status, updatedAt: DateTime.now());
      }
      return flag;
    }).toList();
  }

  FeatureFlag? getFeatureFlag(String id) {
    try {
      return state.firstWhere((flag) => flag.id == id);
    } catch (e) {
      return null;
    }
  }

  List<FeatureFlag> getCriticalFeatures() {
    return state.where((flag) => flag.priority == FeaturePriority.critical).toList();
  }

  List<FeatureFlag> getKillSwitchFeatures() {
    return state.where((flag) => flag.isKillSwitch).toList();
  }

  List<FeatureFlag> getEmergencyFeatures() {
    return state.where((flag) => flag.status == FeatureStatus.emergencyDisabled).toList();
  }

  int getActiveFeatureCount() {
    return state.where((flag) => flag.isEnabled && flag.status == FeatureStatus.active).length;
  }

  int getEmergencyFeatureCount() {
    return state.where((flag) => flag.status == FeatureStatus.emergencyDisabled).length;
  }
}

final featureFlagProvider = StateNotifierProvider<FeatureFlagService, List<FeatureFlag>>((ref) => FeatureFlagService());
