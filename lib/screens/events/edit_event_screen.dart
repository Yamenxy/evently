import 'package:flutter/material.dart';

import '../../app/app_state.dart';
import '../../l10n/app_localizations.dart';
import '../../models/event.dart';
import '../../utils/asset_paths.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/category_chip.dart';

class EditEventScreen extends StatefulWidget {
  const EditEventScreen({super.key});

  @override
  State<EditEventScreen> createState() => _EditEventScreenState();
}

class _EditEventScreenState extends State<EditEventScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();

  String _categoryId = 'bookClub';
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();
  Event? _event;
  bool _initialized = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  void _initFromEvent(Event event) {
    _titleController.text = event.title;
    _descriptionController.text = event.description;
    _locationController.text = event.location;
    _categoryId = event.categoryId;
    _selectedDate = event.dateTime;
    _selectedTime = TimeOfDay.fromDateTime(event.dateTime);
    _initialized = true;
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (date != null) setState(() => _selectedDate = date);
  }

  Future<void> _pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (time != null) setState(() => _selectedTime = time);
  }

  void _submit() {
    if (_event == null) return;
    final appState = AppStateScope.of(context);
    final dateTime = DateTime(
      _selectedDate.year,
      _selectedDate.month,
      _selectedDate.day,
      _selectedTime.hour,
      _selectedTime.minute,
    );
    final updated = _event!.copyWith(
      title: _titleController.text.trim().isEmpty
          ? _event!.title
          : _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      categoryId: _categoryId,
      dateTime: dateTime,
      location: _locationController.text.trim(),
    );
    appState.updateEvent(updated);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final appState = AppStateScope.of(context);
    final eventId = ModalRoute.of(context)?.settings.arguments as String?;

    if (!_initialized) {
      final match = appState.events.where((e) => e.id == eventId).toList();
      if (match.isNotEmpty) {
        _event = match.first;
        _initFromEvent(_event!);
      }
    }

    if (_event == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.t('editEvent'))),
        body: Center(child: Text(l10n.t('noEvents'))),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.t('editEvent'))),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(20),
                ),
                alignment: Alignment.center,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    AssetPaths.categoryImage(_categoryId),
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 44,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: AppState.categories.length - 1,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final category = AppState.categories[index + 1];
                    return CategoryChip(
                      text: l10n.t(category),
                      selected: _categoryId == category,
                      onTap: () => setState(() => _categoryId = category),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              Text(l10n.t('title')),
              const SizedBox(height: 8),
              AppTextField(
                hintText: l10n.t('eventTitleHint'),
                controller: _titleController,
              ),
              const SizedBox(height: 12),
              Text(l10n.t('description')),
              const SizedBox(height: 8),
              AppTextField(
                hintText: l10n.t('eventDescriptionHint'),
                controller: _descriptionController,
              ),
              const SizedBox(height: 12),
              Text(l10n.t('location')),
              const SizedBox(height: 8),
              AppTextField(
                hintText: l10n.t('locationHint'),
                controller: _locationController,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Icon(Icons.calendar_today_outlined),
                  const SizedBox(width: 10),
                  Text(l10n.t('eventDate')),
                  const Spacer(),
                  TextButton(
                    onPressed: _pickDate,
                    child: Text(l10n.formatDateLong(_selectedDate)),
                  ),
                ],
              ),
              Row(
                children: [
                  const Icon(Icons.access_time),
                  const SizedBox(width: 10),
                  Text(l10n.t('eventTime')),
                  const Spacer(),
                  TextButton(
                    onPressed: _pickTime,
                    child: Text(l10n.formatTime(_selectedTime)),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              AppButton(text: l10n.t('updateEvent'), onPressed: _submit),
            ],
          ),
        ),
      ),
    );
  }
}
