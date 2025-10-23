import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:musaned_control_pannel/services/app_version_service.dart';
import 'package:musaned_control_pannel/services/feature_flag_service.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  final _versionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final currentVersion = ref.read(appVersionProvider);
    _versionController.text = currentVersion.versionNumber.toString();
  }

  @override
  void dispose() {
    _versionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appVersion = ref.watch(appVersionProvider);
    final criticalFeatures = ref.read(featureFlagProvider.notifier).getCriticalFeatures();
    final emergencyFeatures = ref.read(featureFlagProvider.notifier).getEmergencyFeatures();
    final activeFeatureCount = ref.read(featureFlagProvider.notifier).getActiveFeatureCount();

    return Scaffold(
      appBar: AppBar(title: const Text('Musaned Control Panel'), backgroundColor: Theme.of(context).colorScheme.inversePrimary, elevation: 2),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome to Musaned Control Panel',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.primary),
            ),
            const SizedBox(height: 16),
            Text(
              'Manage your mobile application settings, version control, screen rollout, and emergency controls from this centralized dashboard.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 48),

            // App Version Section
            _buildSectionCard(context, 'App Version Control', 'Manage app version and force update settings', Icons.system_update, Colors.blue, [
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _versionController,
                      decoration: const InputDecoration(labelText: 'Version Number', border: OutlineInputBorder(), hintText: 'e.g., 1, 2, 3'),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Force Update'),
                      Switch(
                        value: appVersion.forceUpdate,
                        onChanged: (value) {
                          ref.read(appVersionProvider.notifier).toggleForceUpdate();
                        },
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    final versionNumber = int.tryParse(_versionController.text);
                    if (versionNumber != null) {
                      ref.read(appVersionProvider.notifier).updateVersionAPI(versionNumber, appVersion.forceUpdate);
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Version update initiated!')));
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please enter a valid version number')));
                    }
                  },
                  icon: const Icon(Icons.update),
                  label: const Text('Update Version'),
                ),
              ),
            ]),

            const SizedBox(height: 32),

            // Screen Flags Section
            _buildSectionCard(context, 'Screen Flags', 'Control rollout of new refactored screens', Icons.screen_rotation, Colors.green, [
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Screen Rollout Management', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  ElevatedButton.icon(onPressed: () => context.go('/screen-flags'), icon: const Icon(Icons.arrow_forward), label: const Text('Manage Screens')),
                ],
              ),
              const SizedBox(height: 16),
              const Text('Control which screens use old vs. new implementations. Manage rollout strategy for app redesigns and feature updates.'),
            ]),

            const SizedBox(height: 32),

            // Push Notifications Section
            _buildSectionCard(context, 'Push Notifications', 'Send targeted notifications to users', Icons.notifications, Colors.purple, [
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Notification Management', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  ElevatedButton.icon(onPressed: () => context.go('/push-notifications'), icon: const Icon(Icons.arrow_forward), label: const Text('Manage Notifications')),
                ],
              ),
              const SizedBox(height: 16),
              const Text('Create, schedule, and send push notifications to specific user segments. Manage notification campaigns and track delivery status.'),
            ]),

            const SizedBox(height: 32),

            // Feature Flags Section
            _buildSectionCard(context, 'Feature Flags', 'Manage app features and functionality', Icons.flag, Colors.indigo, [
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Feature Management', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  ElevatedButton.icon(onPressed: () => context.go('/feature-flags'), icon: const Icon(Icons.arrow_forward), label: const Text('Manage Features')),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Icon(Icons.check_circle, color: Colors.green, size: 32),
                            const SizedBox(height: 8),
                            Text('$activeFeatureCount', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
                            const Text('Active Features', style: TextStyle(fontSize: 12)),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Icon(Icons.warning, color: Colors.orange, size: 32),
                            const SizedBox(height: 8),
                            Text('${emergencyFeatures.length}', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
                            const Text('Emergency Disabled', style: TextStyle(fontSize: 12)),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Icon(Icons.priority_high, color: Colors.red, size: 32),
                            const SizedBox(height: 8),
                            Text('${criticalFeatures.length}', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
                            const Text('Critical Features', style: TextStyle(fontSize: 12)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text('Use the button above to manage feature flags, toggle functionality, and control app behavior. Critical features can be emergency killed if needed.'),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard(BuildContext context, String title, String description, IconData icon, Color color, List<Widget> children) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
                  child: Icon(icon, size: 32, color: color),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold, color: color),
                      ),
                      Text(description, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)),
                    ],
                  ),
                ),
              ],
            ),
            ...children,
          ],
        ),
      ),
    );
  }
}
