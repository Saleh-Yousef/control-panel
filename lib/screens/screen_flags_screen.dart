import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:musaned_control_pannel/models/screen_flag.dart';
import 'package:musaned_control_pannel/services/screen_flag_service.dart';

class ScreenFlagsScreen extends ConsumerStatefulWidget {
  const ScreenFlagsScreen({super.key});

  @override
  ConsumerState<ScreenFlagsScreen> createState() => _ScreenFlagsScreenState();
}

class _ScreenFlagsScreenState extends ConsumerState<ScreenFlagsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _screenNameController = TextEditingController();
  final _screenDescriptionController = TextEditingController();
  bool _useNewScreen = false;

  @override
  void dispose() {
    _screenNameController.dispose();
    _screenDescriptionController.dispose();
    super.dispose();
  }

  void _showAddDialog() {
    _screenNameController.clear();
    _screenDescriptionController.clear();
    _useNewScreen = false;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Screen Flag'),
        content: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _screenNameController,
                decoration: const InputDecoration(labelText: 'Screen Name', border: OutlineInputBorder()),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a screen name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _screenDescriptionController,
                decoration: const InputDecoration(labelText: 'Description', border: OutlineInputBorder()),
                maxLines: 2,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a description';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Checkbox(
                    value: _useNewScreen,
                    onChanged: (value) {
                      setState(() {
                        _useNewScreen = value ?? false;
                      });
                    },
                  ),
                  const Text('Use New Screen'),
                ],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                final flag = ScreenFlag(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  screenName: _screenNameController.text,
                  description: _screenDescriptionController.text,
                  useNewScreen: _useNewScreen,
                  createdAt: DateTime.now(),
                  updatedAt: DateTime.now(),
                );
                ref.read(screenFlagProvider.notifier).addScreenFlag(flag);
                Navigator.of(context).pop();
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenFlags = ref.watch(screenFlagProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Screen Flags'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.go('/')),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
            child: Row(
              children: [
                Icon(Icons.info_outline, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Control rollout of new refactored screens. Toggle between old and new screen implementations to manage app redesigns.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: screenFlags.isEmpty
                ? const Center(
                    child: Padding(padding: EdgeInsets.all(32.0), child: Text('No screen flags found. Add your first one!')),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: screenFlags.length,
                    itemBuilder: (context, index) {
                      final flag = screenFlags[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          leading: Icon(flag.useNewScreen ? Icons.new_releases : Icons.screen_rotation, color: flag.useNewScreen ? Colors.green : Colors.orange),
                          title: Text(
                            flag.screenName,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: flag.useNewScreen ? Theme.of(context).colorScheme.onSurface : Theme.of(context).colorScheme.onSurfaceVariant,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(flag.description),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: flag.useNewScreen ? Colors.green.withValues(alpha: 0.2) : Colors.orange.withValues(alpha: 0.2),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      flag.useNewScreen ? 'New Screen' : 'Old Screen',
                                      style: TextStyle(color: flag.useNewScreen ? Colors.green[800] : Colors.orange[800], fontSize: 12, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  const Spacer(),
                                  Text(
                                    'Updated: ${_formatDate(flag.updatedAt)}',
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Switch(
                                value: flag.useNewScreen,
                                onChanged: (value) {
                                  ref.read(screenFlagProvider.notifier).toggleScreenFlag(flag.id);
                                },
                              ),
                              PopupMenuButton<String>(
                                onSelected: (value) {
                                  if (value == 'delete') {
                                    _showDeleteDialog(flag);
                                  }
                                },
                                itemBuilder: (context) => [
                                  const PopupMenuItem(
                                    value: 'delete',
                                    child: Row(
                                      children: [
                                        Icon(Icons.delete, color: Colors.red),
                                        SizedBox(width: 8),
                                        Text('Delete', style: TextStyle(color: Colors.red)),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(onPressed: _showAddDialog, child: const Icon(Icons.add)),
    );
  }

  void _showDeleteDialog(ScreenFlag flag) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Screen Flag'),
        content: Text('Are you sure you want to delete "${flag.screenName}"?'),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              ref.read(screenFlagProvider.notifier).deleteScreenFlag(flag.id);
              Navigator.of(context).pop();
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }
}
