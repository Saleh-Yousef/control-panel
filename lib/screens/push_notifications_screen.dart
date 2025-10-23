import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:musaned_control_pannel/models/push_notification.dart';
import 'package:musaned_control_pannel/services/push_notification_service.dart';

class PushNotificationsScreen extends ConsumerStatefulWidget {
  const PushNotificationsScreen({super.key});

  @override
  ConsumerState<PushNotificationsScreen> createState() => _PushNotificationsScreenState();
}

class _PushNotificationsScreenState extends ConsumerState<PushNotificationsScreen> with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _messageController = TextEditingController();
  final _imageUrlController = TextEditingController();
  final _dataController = TextEditingController();

  DateTime _scheduledDate = DateTime.now().add(const Duration(hours: 1));
  TimeOfDay _scheduledTime = TimeOfDay.now();
  List<String> _selectedAudience = ['all'];
  bool _hasExpiry = false;
  DateTime? _expiryDate;
  TimeOfDay? _expiryTime;

  late TabController _tabController;

  final List<String> _audienceOptions = ['all', 'new_users', 'active_users', 'premium_users', 'ios_users', 'android_users', 'beta_testers'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _messageController.dispose();
    _imageUrlController.dispose();
    _dataController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  void _showCreateDialog() {
    _titleController.clear();
    _messageController.clear();
    _imageUrlController.clear();
    _dataController.clear();
    _selectedAudience = ['all'];
    _scheduledDate = DateTime.now().add(const Duration(hours: 1));
    _scheduledTime = TimeOfDay.now();
    _hasExpiry = false;
    _expiryDate = null;
    _expiryTime = null;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Create Push Notification'),
          content: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: _titleController,
                    decoration: const InputDecoration(labelText: 'Title', border: OutlineInputBorder()),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a title';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _messageController,
                    decoration: const InputDecoration(labelText: 'Message', border: OutlineInputBorder()),
                    maxLines: 3,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a message';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _imageUrlController,
                    decoration: const InputDecoration(labelText: 'Image URL (optional)', border: OutlineInputBorder()),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _dataController,
                    decoration: const InputDecoration(labelText: 'Custom Data (JSON, optional)', border: OutlineInputBorder()),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 16),
                  const Text('Target Audience:', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: _audienceOptions
                        .map(
                          (audience) => FilterChip(
                            label: Text(audience.replaceAll('_', ' ')),
                            selected: _selectedAudience.contains(audience),
                            onSelected: (selected) {
                              setState(() {
                                if (selected) {
                                  _selectedAudience.add(audience);
                                } else {
                                  _selectedAudience.remove(audience);
                                }
                              });
                            },
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: ListTile(
                          title: const Text('Schedule Date'),
                          subtitle: Text('${_scheduledDate.day}/${_scheduledDate.month}/${_scheduledDate.year}'),
                          trailing: const Icon(Icons.calendar_today),
                          onTap: () async {
                            final date = await showDatePicker(
                              context: context,
                              initialDate: _scheduledDate,
                              firstDate: DateTime.now(),
                              lastDate: DateTime.now().add(const Duration(days: 365)),
                            );
                            if (date != null) {
                              setState(() {
                                _scheduledDate = date;
                              });
                            }
                          },
                        ),
                      ),
                      Expanded(
                        child: ListTile(
                          title: const Text('Schedule Time'),
                          subtitle: Text(_scheduledTime.format(context)),
                          trailing: const Icon(Icons.access_time),
                          onTap: () async {
                            final time = await showTimePicker(context: context, initialTime: _scheduledTime);
                            if (time != null) {
                              setState(() {
                                _scheduledTime = time;
                              });
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Checkbox(
                        value: _hasExpiry,
                        onChanged: (value) {
                          setState(() {
                            _hasExpiry = value ?? false;
                            if (_hasExpiry) {
                              _expiryDate = DateTime.now().add(const Duration(days: 7));
                              _expiryTime = TimeOfDay.now();
                            } else {
                              _expiryDate = null;
                              _expiryTime = null;
                            }
                          });
                        },
                      ),
                      const Text('Set Expiry Date'),
                    ],
                  ),
                  if (_hasExpiry) ...[
                    Row(
                      children: [
                        Expanded(
                          child: ListTile(
                            title: const Text('Expiry Date'),
                            subtitle: Text(_expiryDate != null ? '${_expiryDate!.day}/${_expiryDate!.month}/${_expiryDate!.year}' : 'Select date'),
                            trailing: const Icon(Icons.calendar_today),
                            onTap: () async {
                              final date = await showDatePicker(
                                context: context,
                                initialDate: _expiryDate ?? DateTime.now().add(const Duration(days: 7)),
                                firstDate: DateTime.now(),
                                lastDate: DateTime.now().add(const Duration(days: 365)),
                              );
                              if (date != null) {
                                setState(() {
                                  _expiryDate = date;
                                });
                              }
                            },
                          ),
                        ),
                        Expanded(
                          child: ListTile(
                            title: const Text('Expiry Time'),
                            subtitle: Text(_expiryTime != null ? _expiryTime!.format(context) : 'Select time'),
                            trailing: const Icon(Icons.access_time),
                            onTap: () async {
                              final time = await showTimePicker(context: context, initialTime: _expiryTime ?? TimeOfDay.now());
                              if (time != null) {
                                setState(() {
                                  _expiryTime = time;
                                });
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  final scheduledDateTime = DateTime(_scheduledDate.year, _scheduledDate.month, _scheduledDate.day, _scheduledTime.hour, _scheduledTime.minute);

                  final expiryDateTime = _hasExpiry && _expiryDate != null && _expiryTime != null
                      ? DateTime(_expiryDate!.year, _expiryDate!.month, _expiryDate!.day, _expiryTime!.hour, _expiryTime!.minute)
                      : null;

                  final notification = PushNotification(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    title: _titleController.text,
                    message: _messageController.text,
                    imageUrl: _imageUrlController.text.isNotEmpty ? _imageUrlController.text : null,
                    data: _dataController.text.isNotEmpty ? {'custom': _dataController.text} : null,
                    targetAudience: _selectedAudience,
                    scheduledAt: scheduledDateTime,
                    expiresAt: expiryDateTime,
                    isSent: false,
                    createdAt: DateTime.now(),
                    updatedAt: DateTime.now(),
                  );

                  ref.read(pushNotificationProvider.notifier).addNotification(notification);
                  Navigator.of(context).pop();
                }
              },
              child: const Text('Create'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final notifications = ref.watch(pushNotificationProvider);
    final scheduledNotifications = ref.read(pushNotificationProvider.notifier).getScheduledNotifications();
    final sentNotifications = ref.read(pushNotificationProvider.notifier).getSentNotifications();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Push Notifications'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.go('/')),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Scheduled', icon: Icon(Icons.schedule)),
            Tab(text: 'Sent', icon: Icon(Icons.done)),
            Tab(text: 'All', icon: Icon(Icons.list)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_buildNotificationsList(scheduledNotifications, 'Scheduled'), _buildNotificationsList(sentNotifications, 'Sent'), _buildNotificationsList(notifications, 'All')],
      ),
      floatingActionButton: FloatingActionButton(onPressed: _showCreateDialog, child: const Icon(Icons.add)),
    );
  }

  Widget _buildNotificationsList(List<PushNotification> notifications, String title) {
    if (notifications.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              title == 'Scheduled'
                  ? Icons.schedule
                  : title == 'Sent'
                  ? Icons.done
                  : Icons.list,
              size: 64,
              color: Colors.grey,
            ),
            const SizedBox(height: 16),
            Text('No $title notifications found', style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.grey)),
            if (title == 'Scheduled') ...[const SizedBox(height: 8), const Text('Create your first notification using the + button')],
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        final notification = notifications[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: Icon(notification.isSent ? Icons.done : Icons.schedule, color: notification.isSent ? Colors.green : Colors.blue),
            title: Text(notification.title, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(notification.message),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 4,
                  children: notification.targetAudience
                      .map(
                        (audience) =>
                            Chip(label: Text(audience.replaceAll('_', ' ')), labelStyle: const TextStyle(fontSize: 10), materialTapTargetSize: MaterialTapTargetSize.shrinkWrap),
                      )
                      .toList(),
                ),
                const SizedBox(height: 4),
                Text(
                  'Scheduled: ${_formatDateTime(notification.scheduledAt)}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
                ),
                if (notification.expiresAt != null)
                  Text(
                    'Expires: ${_formatDateTime(notification.expiresAt!)}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
                  ),
              ],
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!notification.isSent) ...[
                  IconButton(
                    icon: const Icon(Icons.send),
                    onPressed: () {
                      ref.read(pushNotificationProvider.notifier).sendNotification(notification.id);
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Notification sent!')));
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () {
                      // TODO: Implement edit functionality
                    },
                  ),
                ],
                PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == 'delete') {
                      _showDeleteDialog(notification);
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
    );
  }

  void _showDeleteDialog(PushNotification notification) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Notification'),
        content: Text('Are you sure you want to delete "${notification.title}"?'),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              ref.read(pushNotificationProvider.notifier).deleteNotification(notification.id);
              Navigator.of(context).pop();
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} ${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
  }
}
