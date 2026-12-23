import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/data/revision.dart';
import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/l10n/labels.dart';
import '../../../core/models/enums.dart';
import '../../../core/network/app_exception.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../core/widgets/inline_message.dart';
import '../../../core/widgets/submit_state.dart';
import '../../attendance/data/attendance_repository.dart';
import '../data/sites_repository.dart';

/// How many days back an engineer may mark local labour (the server's rule).
const localAttendanceDaysBack = 7;

/// What an engineer marks for local labour.
const localAttendanceChoices = [AttendanceStatus.present, AttendanceStatus.halfDay, AttendanceStatus.absent];

/// The engineer adds local labour to [siteId]: name, phone and trade. They get
/// no app; the engineer marks their attendance on the site board.
Future<void> showAddLocalStaffSheet(BuildContext context, String siteId) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (context) => _AddLocalStaffSheet(siteId: siteId),
);

class _AddLocalStaffSheet extends ConsumerStatefulWidget {
  const _AddLocalStaffSheet({required this.siteId});

  final String siteId;

  @override
  ConsumerState<_AddLocalStaffSheet> createState() => _AddLocalStaffSheetState();
}

class _AddLocalStaffSheetState extends ConsumerState<_AddLocalStaffSheet> with SubmitState {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  var _designation = Designation.helper;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final l10n = AppLocalizations.of(context);
    final name = _name.text.trim();
    final saved = await runSubmit(() async {
      await ref
          .read(sitesRepositoryProvider)
          .addLocalStaff(widget.siteId, name: name, phone: _phone.text.trim(), designation: _designation);
      return true;
    });
    if (saved == null || !mounted) return;
    ref
      ..bump(DataSet.sites)
      ..bump(DataSet.people)
      ..bump(DataSet.attendance);
    Navigator.of(context).pop();
    showSnack(context, l10n.localStaffAdded(name));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    const gap = SizedBox(height: AppSpacing.md);
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.fromLTRB(AppSpacing.lg, 0, AppSpacing.lg, AppSpacing.lg),
            children: [
              Text(l10n.localStaffAdd, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: AppSpacing.xs),
              Text(l10n.localStaffAddHint, style: Theme.of(context).textTheme.bodyMedium),
              gap,
              TextFormField(
                controller: _name,
                decoration: InputDecoration(labelText: l10n.fieldName),
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                validator: requiredText(l10n),
              ),
              gap,
              TextFormField(
                controller: _phone,
                decoration: InputDecoration(labelText: l10n.fieldPhone, prefixIcon: const Icon(Icons.phone_outlined)),
                keyboardType: TextInputType.phone,
                validator: phoneValidator(l10n),
              ),
              gap,
              DropdownButtonFormField<Designation>(
                initialValue: _designation,
                decoration: InputDecoration(labelText: l10n.fieldDesignation),
                items: [
                  for (final designation in Designation.values)
                    DropdownMenuItem(value: designation, child: Text(designation.label(l10n))),
                ],
                onChanged: (value) => setState(() => _designation = value ?? _designation),
              ),
              if (submitError case final error?) ...[gap, InlineMessage(message: error)],
              const SizedBox(height: AppSpacing.lg),
              SubmitButton(label: l10n.localStaffAdd, busy: submitting, onPressed: _save),
            ],
          ),
        ),
      ),
    );
  }
}

/// The engineer lets local labour go: off the site.
Future<void> removeLocalStaff(
  BuildContext context,
  WidgetRef ref, {
  required String siteId,
  required String staffId,
  required String name,
}) async {
  final l10n = AppLocalizations.of(context);
  final confirmed = await showConfirmDialog(
    context,
    title: l10n.localStaffRemoveTitle(name),
    message: l10n.localStaffRemoveMessage,
    confirmLabel: l10n.localStaffRemove,
    destructive: true,
  );
  if (!confirmed || !context.mounted) return;
  try {
    await ref.read(sitesRepositoryProvider).removeLocalStaff(siteId, staffId);
    if (!context.mounted) return;
    ref
      ..bump(DataSet.sites)
      ..bump(DataSet.people)
      ..bump(DataSet.attendance);
    showSnack(context, l10n.localStaffRemoved(name));
  } on AppException catch (error) {
    if (context.mounted) showErrorSnack(context, error);
  }
}

/// Present, half day or absent for local labour on [date]; the chosen one is
/// what is recorded now. Tapping another changes the day.
class LocalAttendanceButtons extends ConsumerStatefulWidget {
  const LocalAttendanceButtons({super.key, required this.staffId, required this.date, this.current, this.siteId});

  final String staffId;

  /// The site whose board this is (someone can be on several).
  final String? siteId;

  /// YYYY-MM-DD
  final String date;
  final AttendanceStatus? current;

  @override
  ConsumerState<LocalAttendanceButtons> createState() => _LocalAttendanceButtonsState();
}

class _LocalAttendanceButtonsState extends ConsumerState<LocalAttendanceButtons> {
  var _saving = false;

  Future<void> _mark(AttendanceStatus status) async {
    if (_saving || status == widget.current) return;
    final l10n = AppLocalizations.of(context);
    setState(() => _saving = true);
    try {
      await ref
          .read(attendanceRepositoryProvider)
          .markLocal(staffId: widget.staffId, date: widget.date, status: status, siteId: widget.siteId);
      if (!mounted) return;
      ref.bump(DataSet.attendance);
      showSnack(context, l10n.attendanceSaved);
    } on AppException catch (error) {
      if (mounted) showErrorSnack(context, error);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.attendanceMark, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: AppSpacing.xs),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.xs,
          children: [
            for (final status in localAttendanceChoices)
              ChoiceChip(
                label: Text(status.label(l10n)),
                selected: widget.current == status,
                onSelected: _saving ? null : (_) => _mark(status),
              ),
          ],
        ),
      ],
    );
  }
}
