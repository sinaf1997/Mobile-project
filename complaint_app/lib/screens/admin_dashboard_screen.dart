import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/complaint.dart';
import '../services/app_provider.dart';
import '../utils/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'complaint_detail_screen.dart';
import 'profile_screen.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  int _selectedIndex = 0;
  ComplaintStatus? _filterStatus;
  ComplaintCategory? _filterCategory;
  final _searchCtrl = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AppProvider>().loadComplaints();
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _buildAdminOverview(),
          _buildAllComplaints(),
          const ProfileScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (i) => setState(() => _selectedIndex = i),
        backgroundColor: Colors.white,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.analytics_outlined),
            selectedIcon: Icon(Icons.analytics),
            label: 'Overview',
          ),
          NavigationDestination(
            icon: Icon(Icons.inbox_outlined),
            selectedIcon: Icon(Icons.inbox),
            label: 'All Complaints',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildAdminOverview() {
    return Consumer<AppProvider>(
      builder: (context, provider, _) {
        final stats = provider.stats;

        return RefreshIndicator(
          onRefresh: () => provider.loadComplaints(),
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 130,
                pinned: true,
                backgroundColor: AppTheme.secondary,
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF7E3AF2), Color(0xFF5A21B6)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    padding: const EdgeInsets.fromLTRB(20, 60, 20, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: const [
                        Text(
                          'Admin Dashboard',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          'Manage complaints and feedback',
                          style: TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'System Overview',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      GridView.count(
                        crossAxisCount: 2,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 1.4,
                        children: [
                          StatsCard(
                            label: 'Total Complaints',
                            count: stats['total'] ?? 0,
                            color: AppTheme.secondary,
                            icon: Icons.inbox_rounded,
                          ),
                          StatsCard(
                            label: 'Pending Review',
                            count: stats['pending'] ?? 0,
                            color: AppTheme.warning,
                            icon: Icons.hourglass_empty_rounded,
                          ),
                          StatsCard(
                            label: 'In Progress',
                            count: stats['inProgress'] ?? 0,
                            color: AppTheme.primary,
                            icon: Icons.sync_rounded,
                          ),
                          StatsCard(
                            label: 'Resolved',
                            count: stats['resolved'] ?? 0,
                            color: AppTheme.success,
                            icon: Icons.check_circle_rounded,
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      _buildResolutionRate(stats),
                      const SizedBox(height: 24),
                      const Text(
                        'Pending Complaints',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...provider
                          .getFilteredComplaints(status: ComplaintStatus.pending)
                          .take(5)
                          .map(
                            (c) => ComplaintCard(
                              complaint: c,
                              showUser: true,
                              onTap: () => _openDetail(c.id),
                            ),
                          ),
                      if (provider
                          .getFilteredComplaints(status: ComplaintStatus.pending)
                          .isEmpty)
                        const Center(
                          child: Padding(
                            padding: EdgeInsets.all(20),
                            child: Text(
                              '✅ No pending complaints',
                              style: TextStyle(color: AppTheme.textSecondary),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildResolutionRate(Map<String, int> stats) {
    final total = stats['total'] ?? 0;
    final resolved = stats['resolved'] ?? 0;
    final rate = total == 0 ? 0.0 : resolved / total;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Resolution Rate',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              Text(
                '${(rate * 100).toStringAsFixed(0)}%',
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  color: AppTheme.success,
                  fontSize: 18,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: rate,
            backgroundColor: AppTheme.border,
            valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.success),
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: 8),
          Text(
            '$resolved out of $total complaints resolved',
            style: const TextStyle(
              fontSize: 12,
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAllComplaints() {
    return Consumer<AppProvider>(
      builder: (context, provider, _) {
        final complaints = provider.getFilteredComplaints(
          status: _filterStatus,
          category: _filterCategory,
          searchQuery: _searchQuery,
        );

        return RefreshIndicator(
          onRefresh: () => provider.loadComplaints(),
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                title: const Text('All Complaints'),
                floating: true,
                bottom: PreferredSize(
                  preferredSize: const Size.fromHeight(130),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                    child: Column(
                      children: [
                        TextField(
                          controller: _searchCtrl,
                          onChanged: (v) => setState(() => _searchQuery = v),
                          decoration: InputDecoration(
                            hintText: 'Search complaints...',
                            prefixIcon: const Icon(Icons.search),
                            suffixIcon: _searchQuery.isNotEmpty
                                ? IconButton(
                                    icon: const Icon(Icons.clear),
                                    onPressed: () {
                                      _searchCtrl.clear();
                                      setState(() => _searchQuery = '');
                                    },
                                  )
                                : null,
                          ),
                        ),
                        const SizedBox(height: 8),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              _filterChip('All', null),
                              const SizedBox(width: 8),
                              _filterChip('Pending', ComplaintStatus.pending),
                              const SizedBox(width: 8),
                              _filterChip(
                                'In Progress',
                                ComplaintStatus.inProgress,
                              ),
                              const SizedBox(width: 8),
                              _filterChip(
                                'Resolved',
                                ComplaintStatus.resolved,
                              ),
                              const SizedBox(width: 8),
                              _filterChip(
                                'Rejected',
                                ComplaintStatus.rejected,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (provider.isLoading)
                const SliverFillRemaining(
                  child: Center(
                    child: CircularProgressIndicator(color: AppTheme.primary),
                  ),
                )
              else if (complaints.isEmpty)
                const SliverFillRemaining(
                  child: Center(
                    child: Text(
                      'No complaints found',
                      style: TextStyle(color: AppTheme.textSecondary),
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.all(16),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (ctx, i) => ComplaintCard(
                        complaint: complaints[i],
                        showUser: true,
                        onTap: () => _openDetail(complaints[i].id),
                      ),
                      childCount: complaints.length,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  void _openDetail(String id) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ComplaintDetailScreen(complaintId: id),
      ),
    ).then((_) => context.read<AppProvider>().loadComplaints());
  }

  Widget _filterChip(String label, ComplaintStatus? status) {
    final isSelected = _filterStatus == status;
    return GestureDetector(
      onTap: () => setState(() => _filterStatus = status),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.secondary : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppTheme.secondary : AppTheme.border,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppTheme.textSecondary,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
