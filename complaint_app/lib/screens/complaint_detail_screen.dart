import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../models/complaint.dart';
import '../services/app_provider.dart';
import '../services/complaint_service.dart';
import '../utils/app_theme.dart';
import '../widgets/common_widgets.dart';

class ComplaintDetailScreen extends StatefulWidget {
  final String complaintId;

  const ComplaintDetailScreen({super.key, required this.complaintId});

  @override
  State<ComplaintDetailScreen> createState() => _ComplaintDetailScreenState();
}

class _ComplaintDetailScreenState extends State<ComplaintDetailScreen> {
  Complaint? _complaint;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadComplaint();
  }

  Future<void> _loadComplaint() async {
    final svc = ComplaintService();
    final c = await svc.getComplaintById(widget.complaintId);
    setState(() {
      _complaint = c;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(color: AppTheme.primary)),
      );
    }

    if (_complaint == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Complaint not found')),
      );
    }

    final c = _complaint!;
    final isAdmin = context.watch<AppProvider>().isAdmin;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Complaint Details'),
        actions: [
          if (isAdmin)
            TextButton.icon(
              onPressed: _showRespondDialog,
              icon: const Icon(Icons.reply_rounded, size: 18),
              label: const Text('Respond'),
            ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadComplaint,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppTheme.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CategoryChip(category: c.category),
                        const Spacer(),
                        StatusBadge(status: c.status),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text(
                      c.title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      c.description,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppTheme.textSecondary,
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Info row
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.border),
                ),
                child: Column(
                  children: [
                    _infoRow(
                      Icons.person_outline,
                      'Submitted by',
                      c.isAnonymous ? 'Anonymous' : c.userName,
                    ),
                    const Divider(height: 20),
                    _infoRow(
                      Icons.calendar_today_outlined,
                      'Submitted on',
                      DateFormat('MMMM d, yyyy – h:mm a').format(c.createdAt),
                    ),
                    const Divider(height: 20),
                    _infoRow(
                      Icons.update_rounded,
                      'Last updated',
                      DateFormat('MMMM d, yyyy – h:mm a').format(c.updatedAt),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Timeline
              const Text(
                'Activity Timeline',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              _buildTimeline(c),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppTheme.textSecondary),
        const SizedBox(width: 10),
        Text(
          '$label: ',
          style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }

  Widget _buildTimeline(Complaint c) {
    final events = <_TimelineEvent>[
      _TimelineEvent(
        title: 'Complaint Submitted',
        subtitle: c.isAnonymous ? 'Anonymous' : c.userName,
        date: c.createdAt,
        status: ComplaintStatus.pending,
        isFirst: true,
      ),
      ...c.responses.map(
        (r) => _TimelineEvent(
          title: r.newStatus.statusLabel,
          subtitle: '${r.adminName}: ${r.message}',
          date: r.createdAt,
          status: r.newStatus,
          isFirst: false,
        ),
      ),
    ];

    return Column(
      children: events.asMap().entries.map((entry) {
        final idx = entry.key;
        final e = entry.value;
        final isLast = idx == events.length - 1;
        return _timelineItem(e, isLast);
      }).toList(),
    );
  }

  Widget _timelineItem(_TimelineEvent e, bool isLast) {
    final color = e.isFirst ? AppTheme.primary : AppTheme.statusColor(e.status);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(
                e.isFirst
                    ? Icons.flag_rounded
                    : _statusIcon(e.status),
                color: color,
                size: 18,
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 50,
                color: AppTheme.border,
              ),
          ],
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    e.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppTheme.textPrimary,
                      fontSize: 14,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    DateFormat('MMM d, h:mm a').format(e.date),
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                e.subtitle,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppTheme.textSecondary,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ],
    );
  }

  IconData _statusIcon(ComplaintStatus s) {
    switch (s) {
      case ComplaintStatus.pending:
        return Icons.hourglass_empty_rounded;
      case ComplaintStatus.inProgress:
        return Icons.sync_rounded;
      case ComplaintStatus.resolved:
        return Icons.check_circle_rounded;
      case ComplaintStatus.rejected:
        return Icons.cancel_rounded;
    }
  }

  void _showRespondDialog() {
    final msgCtrl = TextEditingController();
    ComplaintStatus selectedStatus = _complaint!.status;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                20,
                20,
                MediaQuery.of(ctx).viewInsets.bottom + 20,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Respond to Complaint',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Update Status',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textSecondary,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      ComplaintStatus.inProgress,
                      ComplaintStatus.resolved,
                      ComplaintStatus.rejected,
                    ].map((s) {
                      final isSelected = selectedStatus == s;
                      return GestureDetector(
                        onTap: () => setModalState(() => selectedStatus = s),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppTheme.statusColor(s)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: AppTheme.statusColor(s),
                            ),
                          ),
                          child: Text(
                            s.statusLabel,
                            style: TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : AppTheme.statusColor(s),
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: msgCtrl,
                    maxLines: 4,
                    decoration: const InputDecoration(
                      labelText: 'Response Message',
                      hintText: 'Write your response to the complainant...',
                      alignLabelWithHint: true,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () async {
                      if (msgCtrl.text.trim().isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Please write a response message'),
                          ),
                        );
                        return;
                      }
                      final provider = context.read<AppProvider>();
                      await provider.respondToComplaint(
                        complaintId: _complaint!.id,
                        newStatus: selectedStatus,
                        message: msgCtrl.text.trim(),
                      );
                      if (mounted) {
                        Navigator.pop(ctx);
                        await _loadComplaint();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Response submitted successfully'),
                            backgroundColor: AppTheme.success,
                          ),
                        );
                      }
                    },
                    child: const Text('Submit Response'),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class _TimelineEvent {
  final String title;
  final String subtitle;
  final DateTime date;
  final ComplaintStatus status;
  final bool isFirst;

  _TimelineEvent({
    required this.title,
    required this.subtitle,
    required this.date,
    required this.status,
    required this.isFirst,
  });
}

extension on ComplaintStatus {
  String get statusLabel {
    switch (this) {
      case ComplaintStatus.pending:
        return 'Pending';
      case ComplaintStatus.inProgress:
        return 'In Progress';
      case ComplaintStatus.resolved:
        return 'Resolved';
      case ComplaintStatus.rejected:
        return 'Rejected';
    }
  }
}
