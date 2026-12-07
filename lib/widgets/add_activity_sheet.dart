import 'package:flutter/material.dart';

import '../models/activity.dart';

/// Modal bottom sheet form for creating and appending a new activity.
class AddActivitySheet extends StatefulWidget {
  const AddActivitySheet({super.key, required this.onAdd});

  final ValueChanged<Activity> onAdd;

  @override
  State<AddActivitySheet> createState() => _AddActivitySheetState();
}

class _AddActivitySheetState extends State<AddActivitySheet> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _dateController = TextEditingController(text: '24 ธ.ค. 2569');
  final _locationController = TextEditingController();
  final _descController = TextEditingController();

  String _selectedCategory = 'เทคโนโลยี';
  ActivityStatus _selectedStatus = ActivityStatus.open;

  static const Map<String, (IconData, Color)> _categoryStyles = {
    'เทคโนโลยี': (Icons.phone_android_rounded, Color(0xFF2563EB)),
    'อบรม': (Icons.school_rounded, Color(0xFF0891B2)),
    'จิตอาสา': (Icons.park_rounded, Color(0xFF059669)),
    'สัมมนา': (Icons.auto_awesome_rounded, Color(0xFFD97706)),
    'กีฬา': (Icons.directions_run_rounded, Color(0xFF0D9488)),
  };

  @override
  void dispose() {
    _titleController.dispose();
    _dateController.dispose();
    _locationController.dispose();
    _descController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final style = _categoryStyles[_selectedCategory] ??
        (Icons.event_rounded, const Color(0xFF2563EB));
    final newActivity = Activity(
      id: 'act-${DateTime.now().millisecondsSinceEpoch}',
      title: _titleController.text.trim(),
      category: _selectedCategory,
      dateText: _dateController.text.trim(),
      timeText: '09:00 - 12:00 น.',
      location: _locationController.text.trim(),
      description: _descController.text.trim().isEmpty
          ? 'กิจกรรมใหม่ที่เพิ่มเข้าระบบสำหรับนักศึกษาและผู้สนใจทั่วไป'
          : _descController.text.trim(),
      participants: 1,
      maxParticipants: 50,
      status: _selectedStatus,
      icon: style.$1,
      accentColor: style.$2,
    );
    widget.onAdd(newActivity);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(20, 12, 20, 20 + bottomInset),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xFFCBD5E1),
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'เพิ่มกิจกรรมใหม่',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _titleController,
                  decoration: const InputDecoration(
                    labelText: 'ชื่อกิจกรรม',
                    hintText: 'เช่น อบรมการสร้างแอปด้วย Flutter',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'กรุณากรอกชื่อกิจกรรม';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _selectedCategory,
                        decoration: const InputDecoration(
                          labelText: 'หมวดหมู่',
                          border: OutlineInputBorder(),
                        ),
                        items: _categoryStyles.keys
                            .map(
                              (cat) => DropdownMenuItem(
                                value: cat,
                                child: Text(cat),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => _selectedCategory = value);
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: DropdownButtonFormField<ActivityStatus>(
                        initialValue: _selectedStatus,
                        decoration: const InputDecoration(
                          labelText: 'สถานะ',
                          border: OutlineInputBorder(),
                        ),
                        items: ActivityStatus.values
                            .map(
                              (status) => DropdownMenuItem(
                                value: status,
                                child: Text(
                                  status.label,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => _selectedStatus = value);
                          }
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _dateController,
                  decoration: const InputDecoration(
                    labelText: 'วันที่จัดกิจกรรม',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'กรุณากรอกวันที่';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _locationController,
                  decoration: const InputDecoration(
                    labelText: 'สถานที่',
                    hintText: 'เช่น ห้องประชุม 201 อาคารเรียนรวม',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'กรุณากรอกสถานที่';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _descController,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'รายละเอียดเพิ่มเติม (ไม่บังคับ)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: FilledButton.icon(
                    onPressed: _submit,
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF2563EB),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    icon: const Icon(Icons.add_circle_outline_rounded),
                    label: const Text(
                      'บันทึกกิจกรรม',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
