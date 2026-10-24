import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:medication_reminder/features/medication/domain/entities/medication.dart';
import 'package:medication_reminder/features/medication/domain/repositories/medication_repository.dart';
import 'package:medication_reminder/features/medication/presentation/bloc/medication_bloc.dart';
import 'package:medication_reminder/features/schedule/domain/entities/dose_schedule.dart';
import 'package:medication_reminder/features/schedule/domain/usecases/occurrence_generator.dart';
import 'package:medication_reminder/features/schedule/domain/usecases/reminder_planner.dart';
import 'package:medication_reminder/l10n/app_localizations.dart';

enum ScheduleType {
  dailyTimes,
  specificWeekdays,
  everyXHours,
  everyXDays,
  cyclePattern,
  asNeeded,
  selectedDates,
}

class AddEditMedicationScreen extends StatefulWidget {
  const AddEditMedicationScreen({super.key, this.medicationId});

  final String? medicationId;

  @override
  State<AddEditMedicationScreen> createState() =>
      _AddEditMedicationScreenState();
}

class _AddEditMedicationScreenState extends State<AddEditMedicationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _formController = TextEditingController();
  final _strengthController = TextEditingController();
  final _doseAmountController = TextEditingController(text: '1');
  final _doseUnitController = TextEditingController();
  final _notesController = TextEditingController();
  final _instructionsController = TextEditingController();
  final _photoPathController = TextEditingController();

  final _stockController = TextEditingController();
  final _lowStockThresholdController = TextEditingController(text: '5');

  ScheduleType _scheduleType = ScheduleType.dailyTimes;
  List<TimeOfDay> _selectedTimes = [const TimeOfDay(hour: 8, minute: 0)];
  Set<int> _selectedWeekdays = {1, 2, 3, 4, 5, 6, 7}; // Mon..Sun
  int _intervalHours = 8;
  int _intervalDays = 2;
  int _daysOn = 21;
  int _daysOff = 7;
  int _minHoursBetweenDoses = 4;
  final List<DateTime> _additionalOccurrences = [];
  final List<DateTime> _selectedOccurrences = [];

  DateTime _startDate = DateTime.now();
  DateTime? _endDate;
  int? _totalDoses;
  bool _isCritical = false;

  bool _isLoadingMedication = false;
  bool _isSaving = false;
  Medication? _existingMedication;

  @override
  void initState() {
    super.initState();
    if (widget.medicationId != null) {
      unawaited(_loadExistingMedication(widget.medicationId!));
    }
  }

  Future<void> _loadExistingMedication(String id) async {
    setState(() => _isLoadingMedication = true);
    final repo = getIt<MedicationRepository>();

    final medResult = await repo.getMedication(id);
    final scheduleResult = await repo.getScheduleForMedication(id);
    final inventoryResult = await repo.getInventoryForMedication(id);

    if (mounted) {
      medResult.fold(
        (_) {},
        (med) {
          _existingMedication = med;
          _nameController.text = med.name;
          _formController.text = med.form;
          _strengthController.text = med.strength;
          _doseAmountController.text = med.doseAmount.toString();
          _doseUnitController.text = med.doseUnit;
          _notesController.text = med.notes ?? '';
          _instructionsController.text = med.instructions ?? '';
          _photoPathController.text = med.photoPath ?? '';
          _isCritical = med.isCritical;
          _startDate = med.startDate;
          _endDate = med.endDate;
        },
      );

      scheduleResult.fold(
        (_) {},
        (schedule) {
          if (schedule != null) {
            _parseSchedule(schedule);
          }
        },
      );

      inventoryResult.fold(
        (_) {},
        (inv) {
          if (inv != null) {
            _stockController.text = (inv['currentQuantity'] as double)
                .toString();
            _lowStockThresholdController.text =
                (inv['lowStockThreshold'] as double).toString();
          }
        },
      );

      setState(() => _isLoadingMedication = false);
    }
  }

  void _parseSchedule(DoseSchedule schedule) {
    _startDate = schedule.startDate;
    _endDate = schedule.endDate;
    _totalDoses = schedule.totalDoses;

    schedule.map(
      dailyTimes: (value) {
        _scheduleType = ScheduleType.dailyTimes;
        _selectedTimes = value.timesOfDay.map(_parseTimeString).toList();
        _additionalOccurrences
          ..clear()
          ..addAll(value.additionalOccurrences);
      },
      specificWeekdays: (value) {
        _scheduleType = ScheduleType.specificWeekdays;
        _selectedWeekdays = value.weekdays.toSet();
        _selectedTimes = value.timesOfDay.map(_parseTimeString).toList();
        _additionalOccurrences
          ..clear()
          ..addAll(value.additionalOccurrences);
      },
      everyXHours: (value) {
        _scheduleType = ScheduleType.everyXHours;
        _intervalHours = value.hours;
        _selectedTimes = [TimeOfDay.fromDateTime(schedule.startDate)];
        _additionalOccurrences
          ..clear()
          ..addAll(value.additionalOccurrences);
      },
      everyXDays: (value) {
        _scheduleType = ScheduleType.everyXDays;
        _intervalDays = value.days;
        _selectedTimes = value.timesOfDay.map(_parseTimeString).toList();
        _additionalOccurrences
          ..clear()
          ..addAll(value.additionalOccurrences);
      },
      cyclePattern: (value) {
        _scheduleType = ScheduleType.cyclePattern;
        _daysOn = value.daysOn;
        _daysOff = value.daysOff;
        _selectedTimes = value.timesOfDay.map(_parseTimeString).toList();
        _additionalOccurrences
          ..clear()
          ..addAll(value.additionalOccurrences);
      },
      asNeeded: (value) {
        _scheduleType = ScheduleType.asNeeded;
        _minHoursBetweenDoses = value.minHoursBetweenDoses;
        _additionalOccurrences.clear();
      },
      selectedDates: (value) {
        _scheduleType = ScheduleType.selectedDates;
        _selectedOccurrences
          ..clear()
          ..addAll(value.occurrences);
        _additionalOccurrences.clear();
      },
    );
  }

  TimeOfDay _parseTimeString(String timeStr) {
    final parts = timeStr.split(':');
    return TimeOfDay(
      hour: int.tryParse(parts[0]) ?? 8,
      minute: int.tryParse(parts[1]) ?? 0,
    );
  }

  String _formatTimeOfDay(TimeOfDay tod) {
    final hour = tod.hour.toString().padLeft(2, '0');
    final minute = tod.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  DoseSchedule _buildCurrentSchedule() {
    final timesOfDayStrings = _selectedTimes.map(_formatTimeOfDay).toList();

    switch (_scheduleType) {
      case ScheduleType.dailyTimes:
        return DoseSchedule.dailyTimes(
          timezoneId: 'UTC',
          startDate: _startDate,
          endDate: _endDate,
          totalDoses: _totalDoses,
          graceMinutes: 30,
          snoozeMinutes: 10,
          repeatEveryMinutes: 5,
          maxRepeats: 3,
          timesOfDay: timesOfDayStrings.isEmpty ? ['08:00'] : timesOfDayStrings,
          additionalOccurrences: _additionalOccurrences,
        );
      case ScheduleType.specificWeekdays:
        return DoseSchedule.specificWeekdays(
          timezoneId: 'UTC',
          startDate: _startDate,
          endDate: _endDate,
          totalDoses: _totalDoses,
          graceMinutes: 30,
          snoozeMinutes: 10,
          repeatEveryMinutes: 5,
          maxRepeats: 3,
          weekdays: _selectedWeekdays.isEmpty
              ? [1]
              : _selectedWeekdays.toList(),
          timesOfDay: timesOfDayStrings.isEmpty ? ['08:00'] : timesOfDayStrings,
          additionalOccurrences: _additionalOccurrences,
        );
      case ScheduleType.everyXHours:
        final firstTime = _selectedTimes.isNotEmpty
            ? _selectedTimes.first
            : const TimeOfDay(hour: 8, minute: 0);
        final startDateTime = DateTime(
          _startDate.year,
          _startDate.month,
          _startDate.day,
          firstTime.hour,
          firstTime.minute,
        );
        return DoseSchedule.everyXHours(
          timezoneId: 'UTC',
          startDate: startDateTime,
          endDate: _endDate,
          totalDoses: _totalDoses,
          graceMinutes: 30,
          snoozeMinutes: 10,
          repeatEveryMinutes: 5,
          maxRepeats: 3,
          hours: _intervalHours,
          additionalOccurrences: _additionalOccurrences,
        );
      case ScheduleType.everyXDays:
        return DoseSchedule.everyXDays(
          timezoneId: 'UTC',
          startDate: _startDate,
          endDate: _endDate,
          totalDoses: _totalDoses,
          graceMinutes: 30,
          snoozeMinutes: 10,
          repeatEveryMinutes: 5,
          maxRepeats: 3,
          days: _intervalDays,
          timesOfDay: timesOfDayStrings.isEmpty ? ['08:00'] : timesOfDayStrings,
          additionalOccurrences: _additionalOccurrences,
        );
      case ScheduleType.cyclePattern:
        return DoseSchedule.cyclePattern(
          timezoneId: 'UTC',
          startDate: _startDate,
          endDate: _endDate,
          totalDoses: _totalDoses,
          graceMinutes: 30,
          snoozeMinutes: 10,
          repeatEveryMinutes: 5,
          maxRepeats: 3,
          daysOn: _daysOn,
          daysOff: _daysOff,
          timesOfDay: timesOfDayStrings.isEmpty ? ['08:00'] : timesOfDayStrings,
          additionalOccurrences: _additionalOccurrences,
        );
      case ScheduleType.asNeeded:
        return DoseSchedule.asNeeded(
          timezoneId: 'UTC',
          startDate: _startDate,
          endDate: _endDate,
          totalDoses: _totalDoses,
          graceMinutes: 30,
          snoozeMinutes: 10,
          repeatEveryMinutes: 5,
          maxRepeats: 3,
          minHoursBetweenDoses: _minHoursBetweenDoses,
        );
      case ScheduleType.selectedDates:
        return DoseSchedule.selectedDates(
          timezoneId: 'UTC',
          startDate: _startDate,
          endDate: _endDate,
          totalDoses: _totalDoses,
          graceMinutes: 30,
          snoozeMinutes: 10,
          repeatEveryMinutes: 5,
          maxRepeats: 3,
          occurrences: _selectedOccurrences,
        );
    }
  }

  Future<void> _addOccurrence() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: _startDate.isAfter(now) ? _startDate : now,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: DateTime(now.year + 5, now.month, now.day),
    );
    if (date == null || !mounted) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (time == null || !mounted) return;

    final occurrence = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );
    setState(() {
      final occurrences = _scheduleType == ScheduleType.selectedDates
          ? _selectedOccurrences
          : _additionalOccurrences;
      if (!occurrences.any((value) => value.isAtSameMomentAs(occurrence))) {
        occurrences
          ..add(occurrence)
          ..sort();
      }
    });
  }

  void _removeOccurrence(DateTime occurrence) {
    setState(() {
      if (_scheduleType == ScheduleType.selectedDates) {
        _selectedOccurrences.removeWhere(
          (value) => value.isAtSameMomentAs(occurrence),
        );
      } else {
        _additionalOccurrences.removeWhere(
          (value) => value.isAtSameMomentAs(occurrence),
        );
      }
    });
  }

  Future<void> _editDoseTime(TimeOfDay currentTime) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: currentTime,
    );
    if (picked == null || !mounted) return;
    final duplicate = _selectedTimes.any(
      (time) =>
          time != currentTime &&
          time.hour == picked.hour &&
          time.minute == picked.minute,
    );
    if (duplicate) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.timeAlreadyAdded)),
      );
      return;
    }
    setState(() {
      final index = _selectedTimes.indexOf(currentTime);
      if (index >= 0) _selectedTimes[index] = picked;
      _selectedTimes.sort(
        (a, b) => (a.hour * 60 + a.minute).compareTo(b.hour * 60 + b.minute),
      );
    });
  }

  Future<void> _addDoseTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked == null || !mounted) return;

    final duplicate = _selectedTimes.any(
      (time) => time.hour == picked.hour && time.minute == picked.minute,
    );
    if (duplicate) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.timeAlreadyAdded)),
      );
      return;
    }

    setState(() {
      _selectedTimes.add(picked);
      _selectedTimes.sort(
        (a, b) => (a.hour * 60 + a.minute).compareTo(b.hour * 60 + b.minute),
      );
    });
  }

  Future<void> _editOccurrenceTime(DateTime occurrence) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(occurrence),
    );
    if (picked == null || !mounted) return;
    final updated = DateTime(
      occurrence.year,
      occurrence.month,
      occurrence.day,
      picked.hour,
      picked.minute,
    );
    setState(() {
      final occurrences = _scheduleType == ScheduleType.selectedDates
          ? _selectedOccurrences
          : _additionalOccurrences;
      occurrences
        ..removeWhere((value) => value.isAtSameMomentAs(occurrence))
        ..add(updated)
        ..sort();
    });
  }

  List<DateTime> _generateNextDoses() {
    if (_scheduleType == ScheduleType.asNeeded) return [];
    final schedule = _buildCurrentSchedule();
    final generator = DoseOccurrenceGenerator();
    final now = DateTime.now();
    final windowEnd = now.add(const Duration(days: 60));
    final occurrences = generator.generate(schedule, now, windowEnd);
    return occurrences.take(5).toList();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.medicationId != null;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? l10n.editMedication : l10n.addMedication),
      ),
      body: _isLoadingMedication
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildSectionHeader(l10n.medicationName),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _nameController,
                      decoration: InputDecoration(
                        labelText: '${l10n.medicationName} *',
                        hintText: 'Paracetamol',
                      ),
                      validator: (v) => v == null || v.trim().isEmpty
                          ? l10n.medicationNameRequired
                          : null,
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _formController,
                            decoration: InputDecoration(
                              labelText: l10n.form,
                              hintText: 'Tablet, Capsule, Syrup',
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextFormField(
                            controller: _strengthController,
                            decoration: InputDecoration(
                              labelText: l10n.strength,
                              hintText: '500mg, 10ml',
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _doseAmountController,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              labelText: l10n.doseAmount,
                              hintText: '1',
                            ),
                            validator: (v) {
                              if (v != null && v.isNotEmpty) {
                                final amount = double.tryParse(v);
                                if (amount == null || amount <= 0) {
                                  return l10n.invalidDoseAmount;
                                }
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextFormField(
                            controller: _doseUnitController,
                            decoration: InputDecoration(
                              labelText: l10n.doseUnit,
                              hintText: 'pill, ml, puff',
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),
                    _buildSectionHeader(l10n.scheduleBuilder),
                    const SizedBox(height: 12),

                    DropdownButtonFormField<ScheduleType>(
                      initialValue: _scheduleType,
                      decoration: InputDecoration(
                        labelText: l10n.scheduleType,
                      ),
                      items: [
                        DropdownMenuItem(
                          value: ScheduleType.dailyTimes,
                          child: Text(l10n.dailyTimes),
                        ),
                        DropdownMenuItem(
                          value: ScheduleType.specificWeekdays,
                          child: Text(l10n.specificWeekdays),
                        ),
                        DropdownMenuItem(
                          value: ScheduleType.everyXHours,
                          child: Text(l10n.everyXHours),
                        ),
                        DropdownMenuItem(
                          value: ScheduleType.everyXDays,
                          child: Text(l10n.everyXDays),
                        ),
                        DropdownMenuItem(
                          value: ScheduleType.cyclePattern,
                          child: Text(l10n.cyclePattern),
                        ),
                        DropdownMenuItem(
                          value: ScheduleType.asNeeded,
                          child: Text(l10n.asNeeded),
                        ),
                        DropdownMenuItem(
                          value: ScheduleType.selectedDates,
                          child: Text(l10n.selectedDatesSchedule),
                        ),
                      ],
                      onChanged: (val) {
                        if (val != null) {
                          setState(() => _scheduleType = val);
                        }
                      },
                    ),
                    const SizedBox(height: 16),

                    _buildScheduleSpecificFields(),

                    const SizedBox(height: 16),

                    if (_scheduleType != ScheduleType.selectedDates &&
                        _scheduleType != ScheduleType.asNeeded)
                      _buildOccurrenceSection(
                        title: l10n.additionalOccurrences,
                        occurrences: _additionalOccurrences,
                        l10n: l10n,
                      ),

                    if (_scheduleType == ScheduleType.selectedDates)
                      _buildOccurrenceSection(
                        title: l10n.selectedOccurrences,
                        occurrences: _selectedOccurrences,
                        l10n: l10n,
                      ),

                    const SizedBox(height: 16),

                    _buildStartAndEndDates(),

                    const SizedBox(height: 24),
                    _buildLivePreview(),

                    const SizedBox(height: 24),
                    SwitchListTile(
                      title: Text(l10n.criticalMedication),
                      subtitle: Text(l10n.criticalMedicationSub),
                      value: _isCritical,
                      onChanged: (val) => setState(() => _isCritical = val),
                    ),
                    const SizedBox(height: 12),
                    ExpansionTile(
                      tilePadding: EdgeInsets.zero,
                      title: Text(l10n.optionalConfig),
                      leading: const Icon(Icons.tune_rounded),
                      childrenPadding: const EdgeInsets.only(bottom: 12),
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: _stockController,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  labelText: l10n.currentStock,
                                  hintText: '30',
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: TextFormField(
                                controller: _lowStockThresholdController,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  labelText: l10n.lowStockThreshold,
                                  hintText: '5',
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _notesController,
                          maxLines: 2,
                          decoration: InputDecoration(
                            labelText: l10n.notes,
                            hintText: l10n.notes,
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _photoPathController,
                          decoration: InputDecoration(
                            labelText: l10n.photoPath,
                            hintText: l10n.photoPath,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

      // ALWAYS-VISIBLE Save Button in Sticky Bottom Bar
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            boxShadow: [
              BoxShadow(
                color: Theme.of(context).colorScheme.shadow.withValues(
                  alpha: 0.12,
                ),
                blurRadius: 8,
                offset: Offset(0, -2),
              ),
            ],
          ),
          child: ElevatedButton(
            onPressed: _isSaving ? null : _onSave,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              backgroundColor: Theme.of(context).colorScheme.primary,
              foregroundColor: Theme.of(context).colorScheme.onPrimary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: _isSaving
                ? SizedBox(
                    height: 24,
                    width: 24,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  )
                : Text(isEditing ? l10n.updateMedication : l10n.saveMedication),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      children: [
        Flexible(
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Divider(
            color: colors.primary.withValues(alpha: 0.42),
            thickness: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildScheduleSpecificFields() {
    final l10n = AppLocalizations.of(context)!;
    switch (_scheduleType) {
      case ScheduleType.dailyTimes:
      case ScheduleType.everyXDays:
      case ScheduleType.cyclePattern:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (_scheduleType == ScheduleType.everyXDays) ...[
              Row(
                children: [
                  Text('${l10n.repeatEvery}: '),
                  SizedBox(
                    width: 96,
                    child: TextFormField(
                      initialValue: _intervalDays.toString(),
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        isDense: true,
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (v) {
                        setState(() {
                          _intervalDays = int.tryParse(v) ?? 1;
                        });
                      },
                    ),
                  ),
                  Text(' ${l10n.days}'),
                ],
              ),
              const SizedBox(height: 12),
            ],
            if (_scheduleType == ScheduleType.cyclePattern) ...[
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      initialValue: _daysOn.toString(),
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: l10n.daysOn,
                      ),
                      onChanged: (v) {
                        setState(() {
                          _daysOn = int.tryParse(v) ?? 21;
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      initialValue: _daysOff.toString(),
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: l10n.daysOff,
                      ),
                      onChanged: (v) {
                        setState(() {
                          _daysOff = int.tryParse(v) ?? 7;
                        });
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ],
            _buildDoseTimePickerList(),
          ],
        );

      case ScheduleType.specificWeekdays:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.specificWeekdays),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                for (var day = 1; day <= 7; day++)
                  _buildWeekdayChip(day, _weekdayLabel(day)),
              ],
            ),
            const SizedBox(height: 16),
            _buildDoseTimePickerList(),
          ],
        );

      case ScheduleType.everyXHours:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text('${l10n.repeatEvery}: '),
                SizedBox(
                  width: 96,
                  child: TextFormField(
                    initialValue: _intervalHours.toString(),
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      isDense: true,
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (v) {
                      setState(() {
                        _intervalHours = int.tryParse(v) ?? 8;
                      });
                    },
                  ),
                ),
                Text(' ${l10n.hours}'),
              ],
            ),
            const SizedBox(height: 12),
            _buildFirstDoseTimeRow(l10n),
          ],
        );

      case ScheduleType.asNeeded:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.asNeeded),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: Text(l10n.minHoursBetweenDoses)),
                SizedBox(
                  width: 96,
                  child: TextFormField(
                    initialValue: _minHoursBetweenDoses.toString(),
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      isDense: true,
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (v) {
                      setState(() {
                        _minHoursBetweenDoses = int.tryParse(v) ?? 4;
                      });
                    },
                  ),
                ),
              ],
            ),
          ],
        );
      case ScheduleType.selectedDates:
        return const SizedBox.shrink();
    }
  }

  String _weekdayLabel(int day) {
    final date = DateTime(2023, 1, 2).add(Duration(days: day - 1));
    return DateFormat.E(
      Localizations.localeOf(context).toString(),
    ).format(date);
  }

  Widget _buildWeekdayChip(int day, String label) {
    final selected = _selectedWeekdays.contains(day);
    return FilterChip(
      label: Text(label),
      selected: selected,
      onSelected: (value) {
        setState(() {
          if (value) {
            _selectedWeekdays.add(day);
          } else if (_selectedWeekdays.length > 1) {
            _selectedWeekdays.remove(day);
          }
        });
      },
    );
  }

  Widget _buildOccurrenceSection({
    required String title,
    required List<DateTime> occurrences,
    required AppLocalizations l10n,
  }) {
    final locale = Localizations.localeOf(context).toString();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        if (occurrences.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              l10n.noSelectedOccurrences,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          )
        else
          ...occurrences.map(
            (occurrence) => ListTile(
              contentPadding: EdgeInsets.zero,
              onTap: () => _editOccurrenceTime(occurrence),
              leading: const Icon(Icons.event_outlined),
              title: Text(
                DateFormat.yMMMMEEEEd(locale).format(occurrence),
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              subtitle: Text(
                TimeOfDay.fromDateTime(occurrence).format(context),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              trailing: IconButton(
                tooltip: l10n.removeOccurrence,
                onPressed: () => _removeOccurrence(occurrence),
                icon: const Icon(Icons.close_rounded),
              ),
            ),
          ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: _addOccurrence,
          icon: const Icon(Icons.add_rounded),
          label: Text(l10n.addOccurrence),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(56),
          ),
        ),
      ],
    );
  }

  Widget _buildDoseTimePickerList() {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.doseTimes,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            TextButton.icon(
              onPressed: _addDoseTime,
              icon: const Icon(Icons.add_rounded),
              label: Text(l10n.addTime),
            ),
          ],
        ),
        const SizedBox(height: 4),
        ...List.generate(_selectedTimes.length, (index) {
          final time = _selectedTimes[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Container(
              decoration: BoxDecoration(
                color: colors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: colors.outlineVariant),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Semantics(
                      button: true,
                      label: l10n.editDoseTime,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () => _editDoseTime(time),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  color: colors.primaryContainer,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Icon(
                                  Icons.access_time_rounded,
                                  color: colors.onPrimaryContainer,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Text(
                                  time.format(context),
                                  style: Theme.of(context).textTheme.titleLarge
                                      ?.copyWith(
                                        fontFeatures: const [
                                          FontFeature.tabularFigures(),
                                        ],
                                      ),
                                ),
                              ),
                              Icon(
                                Icons.edit_outlined,
                                color: colors.primary,
                                size: 22,
                              ),
                              const SizedBox(width: 8),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (_selectedTimes.length > 1)
                    IconButton(
                      tooltip: l10n.removeDoseTime,
                      onPressed: () => setState(
                        () => _selectedTimes.remove(time),
                      ),
                      icon: const Icon(Icons.delete_outline_rounded),
                    ),
                  const SizedBox(width: 4),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildFirstDoseTimeRow(AppLocalizations l10n) {
    final colors = Theme.of(context).colorScheme;
    final time = _selectedTimes.isNotEmpty
        ? _selectedTimes.first
        : const TimeOfDay(hour: 8, minute: 0);

    return Semantics(
      button: true,
      label: '${l10n.firstDoseTime}, ${time.format(context)}',
      child: Material(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () async {
            final picked = await showTimePicker(
              context: context,
              initialTime: time,
            );
            if (picked != null) {
              setState(() => _selectedTimes = [picked]);
            }
          },
          child: Container(
            constraints: const BoxConstraints(minHeight: 72),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: colors.outlineVariant),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: colors.primaryContainer,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    Icons.access_time_rounded,
                    color: colors.onPrimaryContainer,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(l10n.firstDoseTime),
                      Text(
                        time.format(context),
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.edit_outlined, color: colors.primary),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStartAndEndDates() {
    final l10n = AppLocalizations.of(context)!;
    final df = DateFormat.yMMMMd(Localizations.localeOf(context).toString());
    return Column(
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.startDate),
          subtitle: Text(df.format(_startDate)),
          trailing: IconButton(
            tooltip: l10n.startDate,
            icon: const Icon(Icons.calendar_today),
            onPressed: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: _startDate,
                firstDate: DateTime.now().subtract(const Duration(days: 365)),
                lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
              );
              if (picked != null) {
                setState(() => _startDate = picked);
              }
            },
          ),
        ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.endDate),
          subtitle: Text(
            _endDate != null ? df.format(_endDate!) : l10n.noEndDate,
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_endDate != null)
                IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () => setState(() => _endDate = null),
                ),
              IconButton(
                icon: const Icon(Icons.calendar_today),
                onPressed: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate:
                        _endDate ?? _startDate.add(const Duration(days: 30)),
                    firstDate: _startDate,
                    lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
                  );
                  if (picked != null) {
                    setState(() => _endDate = picked);
                  }
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLivePreview() {
    final l10n = AppLocalizations.of(context)!;
    final nextDoses = _generateNextDoses();
    final colors = Theme.of(context).colorScheme;
    final df = DateFormat.yMMMd(
      Localizations.localeOf(context).toString(),
    ).add_jm();

    return Card(
      color: colors.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.visibility_outlined,
                  color: colors.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  l10n.livePreview,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (_scheduleType == ScheduleType.asNeeded)
              Text(
                l10n.asNeededNote,
                style: Theme.of(context).textTheme.bodyMedium,
              )
            else if (nextDoses.isEmpty)
              Text(
                l10n.noUpcomingDoses,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              )
            else ...[
              for (var index = 0; index < nextDoses.length; index++)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 22,
                      height: 44,
                      child: Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          if (index < nextDoses.length - 1)
                            Positioned(
                              top: 12,
                              bottom: 0,
                              left: 10,
                              width: 2,
                              child: ColoredBox(color: colors.outlineVariant),
                            ),
                          Positioned(
                            top: 8,
                            child: Container(
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                color: index == 0
                                    ? colors.primary
                                    : colors.secondary,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Text(
                          df.format(nextDoses[index]),
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                fontWeight: index == 0
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                              ),
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _onSave() async {
    final l10n = AppLocalizations.of(context)!;
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.saveFailed),
        ),
      );
      return;
    }
    if (_scheduleType == ScheduleType.selectedDates &&
        _selectedOccurrences.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.noSelectedOccurrences)),
      );
      return;
    }

    setState(() => _isSaving = true);

    try {
      final now = DateTime.now();
      final id = widget.medicationId ?? now.millisecondsSinceEpoch.toString();

      final medication = Medication(
        id: id,
        name: _nameController.text.trim(),
        form: _formController.text.trim(),
        strength: _strengthController.text.trim(),
        doseAmount: double.tryParse(_doseAmountController.text) ?? 1.0,
        doseUnit: _doseUnitController.text.trim(),
        notes: _notesController.text.trim().isEmpty
            ? null
            : _notesController.text.trim(),
        instructions: _instructionsController.text.trim().isEmpty
            ? null
            : _instructionsController.text.trim(),
        colorTag: 'blue',
        photoPath: _photoPathController.text.trim().isEmpty
            ? null
            : _photoPathController.text.trim(),
        isCritical: _isCritical,
        startDate: _startDate,
        endDate: _endDate,
        createdAt: _existingMedication?.createdAt ?? now,
        isActive: _existingMedication?.isActive ?? true,
        updatedAt: now,
      );

      final schedule = _buildCurrentSchedule();
      final stock = double.tryParse(_stockController.text.trim());
      final threshold = double.tryParse(
        _lowStockThresholdController.text.trim(),
      );

      final repo = getIt<MedicationRepository>();
      final saveResult = await repo.saveMedication(
        medication,
        schedule,
        stockQuantity: stock,
        lowStockThreshold: threshold,
      );

      if (saveResult.isLeft()) {
        final message = saveResult.fold(
          (failure) => failure.message,
          (_) => '',
        );
        if (mounted) {
          setState(() => _isSaving = false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('${l10n.saveFailed}: $message')),
          );
        }
        return;
      }

      try {
        await getIt<ReminderPlanner>().plan(now);
      } on Exception catch (error) {
        if (mounted) {
          setState(() => _isSaving = false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                '${l10n.reminderScheduleUpdateFailed}: $error',
              ),
              duration: const Duration(seconds: 8),
            ),
          );
        }
        return;
      }

      if (mounted) {
        setState(() => _isSaving = false);
        getIt<MedicationBloc>().add(
          const MedicationEvent.loadMedications(),
        );
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.savedSuccessfully)),
        );
        if (Navigator.of(context).canPop()) {
          context.pop();
        }
      }
    } on Exception catch (e) {
      if (mounted) {
        setState(() => _isSaving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${l10n.saveFailed}: $e'),
          ),
        );
      }
    }
  }
}
