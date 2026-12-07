import 'package:flutter/material.dart';

import '../data/sample_activities.dart';
import '../models/activity.dart';
import '../widgets/activity_card.dart';
import '../widgets/activity_detail_sheet.dart';
import '../widgets/add_activity_sheet.dart';
import '../widgets/summary_stats_row.dart';

/// Main screen displaying a searchable, filterable list of activities.
class ActivityListScreen extends StatefulWidget {
  const ActivityListScreen({super.key});

  @override
  State<ActivityListScreen> createState() => _ActivityListScreenState();
}

class _ActivityListScreenState extends State<ActivityListScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Activity> _activities = List<Activity>.from(initialActivities);
  ActivityStatus? _selectedStatus;
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Activity> get _filteredActivities {
    final query = _searchQuery.trim().toLowerCase();
    return _activities.where((activity) {
      final matchesStatus =
          _selectedStatus == null || activity.status == _selectedStatus;
      final matchesQuery = query.isEmpty ||
          activity.title.toLowerCase().contains(query) ||
          activity.category.toLowerCase().contains(query) ||
          activity.location.toLowerCase().contains(query);
      return matchesStatus && matchesQuery;
    }).toList();
  }

  int get _activeCount => _activities
      .where(
        (a) =>
            a.status == ActivityStatus.open ||
            a.status == ActivityStatus.ongoing,
      )
      .length;

  int get _completedCount =>
      _activities.where((a) => a.status == ActivityStatus.completed).length;

  void _toggleRegistration(Activity target) {
    setState(() {
      _activities = _activities.map((item) {
        if (item.id != target.id) return item;
        final nextRegistered = !item.isRegistered;
        final nextParticipants = nextRegistered
            ? (item.participants + 1).clamp(0, item.maxParticipants)
            : (item.participants - 1).clamp(0, item.maxParticipants);
        return item.copyWith(
          isRegistered: nextRegistered,
          participants: nextParticipants,
        );
      }).toList();
    });

    final message = target.isRegistered
        ? 'ยกเลิกการลงทะเบียน "${target.title}" แล้ว'
        : 'ลงทะเบียนเข้าร่วม "${target.title}" สำเร็จ';

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
  }

  void _openActivityDetail(Activity activity) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => ActivityDetailSheet(
        activity: activity,
        onToggleRegistration: () => _toggleRegistration(activity),
      ),
    );
  }

  void _openAddActivitySheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => AddActivitySheet(
        onAdd: (newActivity) {
          setState(() {
            _activities.insert(0, newActivity);
          });
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text('เพิ่มกิจกรรม "${newActivity.title}" แล้ว'),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final visibleActivities = _filteredActivities;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: const Color(0xFFE2E8F0)),
        ),
        titleSpacing: 16,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'รายการกิจกรรม',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: Color(0xFF0F172A),
              ),
            ),
            Text(
              'Activity List • ติดตามและลงทะเบียนกิจกรรม',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Color(0xFF64748B),
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF6FF),
                borderRadius: BorderRadius.circular(999),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.event_available_rounded,
                    size: 16,
                    color: Color(0xFF2563EB),
                  ),
                  SizedBox(width: 5),
                  Text(
                    '2569',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1D4ED8),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPadding = constraints.maxWidth > 600 ? 24.0 : 16.0;
            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 14),
                      _SearchField(
                        controller: _searchController,
                        hasQuery: _searchQuery.isNotEmpty,
                        onChanged: (value) =>
                            setState(() => _searchQuery = value),
                        onClear: () {
                          _searchController.clear();
                          setState(() => _searchQuery = '');
                        },
                      ),
                      const SizedBox(height: 12),
                      SummaryStatsRow(
                        totalCount: _activities.length,
                        activeCount: _activeCount,
                        completedCount: _completedCount,
                      ),
                      const SizedBox(height: 12),
                      _StatusFilterBar(
                        selectedStatus: _selectedStatus,
                        onSelect: (status) =>
                            setState(() => _selectedStatus = status),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _selectedStatus == null
                                ? 'กิจกรรมทั้งหมด (${visibleActivities.length} รายการ)'
                                : '${_selectedStatus!.label} (${visibleActivities.length} รายการ)',
                            style: const TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1E293B),
                            ),
                          ),
                          if (_selectedStatus != null || _searchQuery.isNotEmpty)
                            GestureDetector(
                              onTap: () {
                                _searchController.clear();
                                setState(() {
                                  _selectedStatus = null;
                                  _searchQuery = '';
                                });
                              },
                              child: const Text(
                                'ล้างตัวกรอง',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF2563EB),
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Expanded(
                        child: visibleActivities.isEmpty
                            ? const _EmptyActivitiesView()
                            : ListView.builder(
                                padding: const EdgeInsets.only(bottom: 88),
                                itemCount: visibleActivities.length,
                                itemBuilder: (context, index) {
                                  final activity = visibleActivities[index];
                                  return ActivityCard(
                                    activity: activity,
                                    onTap: () => _openActivityDetail(activity),
                                  );
                                },
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddActivitySheet,
        backgroundColor: const Color(0xFF2563EB),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text(
          'เพิ่มกิจกรรม',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({
    required this.controller,
    required this.hasQuery,
    required this.onChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final bool hasQuery;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: 'ค้นหากิจกรรม สถานที่ หรือหมวดหมู่...',
        hintStyle: const TextStyle(color: Color(0xFF94A3B8), fontSize: 14),
        prefixIcon: const Icon(Icons.search_rounded, color: Color(0xFF64748B)),
        suffixIcon: hasQuery
            ? IconButton(
                onPressed: onClear,
                icon: const Icon(Icons.close_rounded, color: Color(0xFF64748B)),
              )
            : null,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFF2563EB), width: 1.5),
        ),
      ),
    );
  }
}

class _StatusFilterBar extends StatelessWidget {
  const _StatusFilterBar({
    required this.selectedStatus,
    required this.onSelect,
  });

  final ActivityStatus? selectedStatus;
  final ValueChanged<ActivityStatus?> onSelect;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _FilterPill(
            label: 'ทั้งหมด',
            isSelected: selectedStatus == null,
            onTap: () => onSelect(null),
          ),
          const SizedBox(width: 8),
          ...ActivityStatus.values.map(
            (status) => Padding(
              padding: const EdgeInsets.only(right: 8),
              child: _FilterPill(
                label: status.label,
                isSelected: selectedStatus == status,
                onTap: () => onSelect(status),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? const Color(0xFF2563EB) : Colors.white,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: isSelected
                  ? const Color(0xFF2563EB)
                  : const Color(0xFFE2E8F0),
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : const Color(0xFF475569),
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptyActivitiesView extends StatelessWidget {
  const _EmptyActivitiesView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 68,
              height: 68,
              decoration: BoxDecoration(
                color: const Color(0xFFE2E8F0),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.event_busy_rounded,
                size: 34,
                color: Color(0xFF64748B),
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'ไม่พบกิจกรรมที่ตรงกับเงื่อนไข',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'ลองเปลี่ยนคำค้นหา หรือเลือกสถานะทั้งหมดเพื่อดูกิจกรรมทั้งหมด',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFF64748B),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
