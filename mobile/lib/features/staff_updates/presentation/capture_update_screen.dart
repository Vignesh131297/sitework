import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/data/revision.dart';
import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/l10n/labels.dart';
import '../../../core/location/location_messages.dart';
import '../../../core/location/location_service.dart';
import '../../../core/media/image_picker_provider.dart';
import '../../../core/models/enums.dart';
import '../../../core/network/app_exception.dart';
import '../../../core/network/error_messages.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/status_colors.dart';
import '../../../core/time/server_clock.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/inline_message.dart';
import '../../../core/widgets/submit_state.dart';
import '../../attendance/data/attendance_repository.dart';
import '../../auth/presentation/session_controller.dart';
import '../data/staff_updates_repository.dart';
import '../data/update_queue.dart';
import '../domain/staff_update_models.dart';

/// What sending also does to attendance: the check-in and check-out photos
/// are taken as part of checking in and out.
enum _Attendance { checkIn, checkOut, none }

/// Photo, description and location for one slot. The update is saved on the
/// phone first and then sent, so a lost connection never loses it.
///
/// For the check-in (or check-out) photo it is the check-in screen: photo,
/// the site when they work on several, then "Check in" records attendance
/// and sends the photo. If they already checked in, it only sends the photo.
class CaptureUpdateScreen extends ConsumerStatefulWidget {
  const CaptureUpdateScreen({super.key, required this.slot});

  final TimeSlot slot;

  @override
  ConsumerState<CaptureUpdateScreen> createState() => _CaptureUpdateScreenState();
}

class _CaptureUpdateScreenState extends ConsumerState<CaptureUpdateScreen> {
  final _formKey = GlobalKey<FormState>();
  final _description = TextEditingController();
  XFile? _photo;
  var _source = PhotoSource.camera;
  DateTime? _capturedAt;
  late Future<LocationResult> _location;
  LocationResult? _located;
  var _sending = false;
  double? _progress;
  String? _error;

  /// The site chosen at check-in, for someone on several sites.
  String? _siteId;

  /// Attendance was recorded here; a retry only resends the photo.
  String? _shiftWorkDate;

  _Attendance _attendanceFor(StaffToday? today) {
    if (!widget.slot.isShiftPhoto || _shiftWorkDate != null || today == null) return _Attendance.none;
    if (widget.slot == TimeSlot.checkIn && !today.checkedIn) return _Attendance.checkIn;
    if (widget.slot == TimeSlot.checkOut && today.checkedIn && !today.checkedOut) return _Attendance.checkOut;
    return _Attendance.none;
  }

  @override
  void initState() {
    super.initState();
    _location = _locate();
    WidgetsBinding.instance.addPostFrameCallback((_) => _recoverOrCapture());
  }

  @override
  void dispose() {
    _description.dispose();
    super.dispose();
  }

  Future<LocationResult> _locate() async {
    final rules = ref.read(staffTodayProvider).value?.rules;
    final result = await ref
        .read(locationServiceProvider)
        .current(timeout: Duration(seconds: rules?.fixTimeoutSeconds ?? 10));
    if (mounted) setState(() => _located = result);
    return result;
  }

  /// Android may close the app while the camera is open; the photo taken
  /// then is recovered here instead of asking again.
  Future<void> _recoverOrCapture() async {
    final picker = ref.read(imagePickerProvider);
    if (Platform.isAndroid) {
      try {
        final lost = await picker.retrieveLostData();
        final file = lost.file;
        if (!lost.isEmpty && file != null) {
          _usePhoto(file, PhotoSource.camera);
          return;
        }
      } on PlatformException {
        // Nothing to recover.
      }
    }
    await _take(ImageSource.camera);
  }

  Future<void> _take(ImageSource source) async {
    final l10n = AppLocalizations.of(context);
    try {
      final file = await ref
          .read(imagePickerProvider)
          .pickImage(
            source: source,
            maxWidth: 1600,
            maxHeight: 1600,
            imageQuality: 85,
            preferredCameraDevice: CameraDevice.rear,
          );
      if (file != null) _usePhoto(file, source == ImageSource.camera ? PhotoSource.camera : PhotoSource.gallery);
    } on PlatformException {
      if (mounted) showSnack(context, l10n.captureCameraFailed);
    }
  }

  void _usePhoto(XFile file, PhotoSource source) {
    if (!mounted) return;
    setState(() {
      _photo = file;
      _source = source;
      // The server judges the slot by its own clock; record that time.
      _capturedAt = ref.read(serverClockProvider.notifier).now();
      _error = null;
    });
  }

  Future<void> _send() async {
    final l10n = AppLocalizations.of(context);
    final photo = _photo;
    if (photo == null) {
      setState(() => _error = l10n.capturePhotoRequired);
      return;
    }
    if (!_formKey.currentState!.validate()) return;
    final session = ref.read(sessionProvider).value;
    if (session == null) return;
    final today = ref.read(staffTodayProvider).value;
    final attendance = _attendanceFor(today);
    final sites = today?.assignments ?? const <TodayAssignment>[];
    if (attendance == _Attendance.checkIn && sites.length > 1 && _siteId == null) {
      setState(() => _error = l10n.shiftChooseSiteRequired);
      return;
    }
    setState(() {
      _sending = true;
      _progress = null;
      _error = null;
    });
    final capturedAt = _capturedAt!;
    var workDate = _shiftWorkDate ?? (widget.slot.isShiftPhoto ? today?.shiftDate : today?.date) ?? isoDate(capturedAt);
    if (attendance != _Attendance.none) {
      // Attendance needs the server (it records the time); the photo can wait.
      try {
        final repository = ref.read(attendanceRepositoryProvider);
        final location = (await _location).toApiFields();
        final record = attendance == _Attendance.checkIn
            ? await repository.checkIn(location, siteId: sites.length > 1 ? _siteId : null)
            : await repository.checkOut(location);
        workDate = record.workDate;
        _shiftWorkDate = record.workDate;
        ref.bump(DataSet.attendance);
      } on AppException catch (error) {
        if (mounted) {
          setState(() {
            _sending = false;
            _error = error.userMessage(l10n);
          });
        }
        return;
      }
      if (!mounted) return;
    }
    final queue = ref.read(updateQueueProvider.notifier);
    final saved = await queue.add(
      userId: session.userId,
      slot: widget.slot,
      workDate: workDate,
      description: _description.text.trim(),
      capturedAt: capturedAt,
      photoSource: _source,
      location: (await _location).toApiFields(),
      photoPath: photo.path,
    );
    final result = await queue.send(
      saved.id,
      onSendProgress: (sent, total) {
        if (mounted && total > 0) setState(() => _progress = sent / total);
      },
    );
    if (!mounted) return;
    switch (result.outcome) {
      case SendOutcome.sent:
        showSnack(context, switch (attendance) {
          _Attendance.checkIn => l10n.checkInDone,
          _Attendance.checkOut => l10n.checkOutDone,
          _Attendance.none => l10n.captureSent(widget.slot.label(l10n)),
        });
        context.pop();
      case SendOutcome.queued:
        showSnack(context, l10n.captureQueued);
        context.pop();
      case SendOutcome.rejected:
        // Shown here, so the copy on the phone isn't needed: the next send saves a fresh one.
        await queue.discard(saved.id);
        setState(() {
          _sending = false;
          _error = result.error!.userMessage(l10n);
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final today = ref.watch(staffTodayProvider).value;
    final allowGallery = today?.rules.allowGallery ?? true;
    final photo = _photo;
    final shift = widget.slot.isShiftPhoto;
    final attendance = _attendanceFor(today);
    final sites = today?.assignments ?? const <TodayAssignment>[];
    final title = switch (attendance) {
      _Attendance.checkIn => l10n.checkIn,
      _Attendance.checkOut => l10n.checkOut,
      _Attendance.none => l10n.captureTitle(widget.slot.label(l10n)),
    };
    final sendLabel = switch (attendance) {
      _Attendance.checkIn => l10n.checkIn,
      _Attendance.checkOut => l10n.checkOut,
      _Attendance.none => shift ? l10n.shiftSendPhoto : l10n.captureSend,
    };
    return PopScope(
      canPop: !_sending,
      child: Scaffold(
        appBar: AppBar(title: Text(title)),
        body: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            children: [
              AspectRatio(
                aspectRatio: 4 / 3,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  child: ColoredBox(
                    color: theme.colorScheme.surfaceContainerHighest,
                    child: photo == null
                        ? Center(
                            child: FilledButton.tonalIcon(
                              onPressed: _sending ? null : () => _take(ImageSource.camera),
                              icon: const Icon(Icons.photo_camera_outlined),
                              label: Text(l10n.slotTakePhoto),
                            ),
                          )
                        : Image.file(File(photo.path), fit: BoxFit.cover, cacheWidth: 1200),
                  ),
                ),
              ),
              Wrap(
                spacing: AppSpacing.sm,
                children: [
                  if (photo != null)
                    TextButton.icon(
                      onPressed: _sending ? null : () => _take(ImageSource.camera),
                      icon: const Icon(Icons.refresh),
                      label: Text(l10n.captureRetake),
                    ),
                  if (allowGallery)
                    TextButton.icon(
                      onPressed: _sending ? null : () => _take(ImageSource.gallery),
                      icon: const Icon(Icons.photo_library_outlined),
                      label: Text(l10n.captureFromGallery),
                    ),
                ],
              ),
              if (_source == PhotoSource.gallery && photo != null)
                InlineMessage(message: l10n.captureGalleryNote, tone: StatusTone.warning),
              if (attendance == _Attendance.checkIn && sites.length > 1) ...[
                const SizedBox(height: AppSpacing.md),
                Text(l10n.shiftChooseSite, style: theme.textTheme.titleSmall),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    for (final a in sites)
                      ChoiceChip(
                        avatar: const Icon(Icons.apartment_outlined),
                        label: Text(a.site.name),
                        selected: _siteId == a.site.id,
                        onSelected: _sending ? null : (_) => setState(() => _siteId = a.site.id),
                      ),
                  ],
                ),
              ],
              const SizedBox(height: AppSpacing.md),
              TextFormField(
                controller: _description,
                enabled: !_sending,
                minLines: shift ? 1 : 3,
                maxLines: 6,
                maxLength: 1000,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  labelText: shift ? l10n.shiftNoteLabel : l10n.captureDescriptionLabel,
                  hintText: shift ? null : l10n.captureDescriptionHint,
                  alignLabelWithHint: true,
                ),
                // A note is optional with the check-in and check-out photos.
                validator: (value) {
                  final length = value?.trim().length ?? 0;
                  if (shift && length == 0) return null;
                  return length < 3 ? l10n.captureDescriptionTooShort : null;
                },
              ),
              _LocationLine(result: _located),
              if (_error != null) ...[const SizedBox(height: AppSpacing.md), InlineMessage(message: _error!)],
              const SizedBox(height: AppSpacing.lg),
              SubmitButton(
                label: _sending && _progress != null ? l10n.captureSending((_progress! * 100).round()) : sendLabel,
                busy: _sending && _progress == null,
                onPressed: _sending ? null : _send,
              ),
              if (_sending && _progress != null) ...[
                const SizedBox(height: AppSpacing.sm),
                LinearProgressIndicator(value: _progress),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Whether the update will carry a location, and what to do if it won't.
class _LocationLine extends ConsumerWidget {
  const _LocationLine({required this.result});

  final LocationResult? result;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final result = this.result;
    final fix = result?.fix;
    final problem = result?.problem;
    final (IconData icon, String text, Color color) = switch (result) {
      null => (Icons.my_location, l10n.checkingLocation, theme.colorScheme.onSurfaceVariant),
      _ when fix != null && fix.isMocked => (
        Icons.wrong_location_outlined,
        l10n.locationMocked,
        theme.colorScheme.error,
      ),
      _ when fix != null && fix.approximate => (
        Icons.location_searching,
        l10n.locationApproximate,
        context.tone(StatusTone.warning).foreground,
      ),
      _ when fix != null => (
        Icons.location_on_outlined,
        l10n.captureLocationFound(fix.accuracyM.round()),
        context.tone(StatusTone.success).foreground,
      ),
      _ => (
        Icons.location_off_outlined,
        '${problem!.message(l10n)} ${l10n.captureLocationMarked}',
        context.tone(StatusTone.warning).foreground,
      ),
    };
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.sm),
      child: Row(
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(text, style: theme.textTheme.bodySmall?.copyWith(color: color)),
          ),
          if (problem != null && problem.hasSettings)
            TextButton(
              onPressed: () => ref.read(locationServiceProvider).openSettingsFor(problem),
              child: Text(l10n.commonOpenSettings),
            )
          else if (fix != null && fix.approximate && !fix.isMocked)
            TextButton(
              onPressed: () => ref.read(locationServiceProvider).openAppSettings(),
              child: Text(l10n.commonOpenSettings),
            ),
        ],
      ),
    );
  }
}
