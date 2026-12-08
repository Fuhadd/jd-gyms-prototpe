import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/util/formatters.dart';
import '../../../core/util/validators.dart';
import '../../../core/widgets/widgets.dart';
import '../data/member_repository.dart';
import '../domain/member_models.dart';

class DetailsScreen extends ConsumerWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final m = ref.watch(memberProvider);
    final data = m.valueOrNull;
    if (data == null) {
      return FlowPage(
        content: [
          const ScreenHeader('Personal details', fallback: Routes.profile),
          const SizedBox(height: 18),
          if (m.hasError)
            ErrorState(
              error: m.error!,
              onRetry: () => ref.invalidate(memberProvider),
            )
          else
            const SkeletonList(header: false),
        ],
      );
    }
    return _Form(m: data.value, offline: data.fromCache);
  }
}

class _Form extends ConsumerStatefulWidget {
  const _Form({required this.m, required this.offline});
  final MemberProfile m;
  final bool offline;

  @override
  ConsumerState<_Form> createState() => _FormState();
}

class _FormState extends ConsumerState<_Form> {
  late final _name = TextEditingController(text: widget.m.fullName);
  late final _email = TextEditingController(text: widget.m.email);
  late final _mobile = TextEditingController(text: widget.m.mobile ?? '');
  late final _dob = TextEditingController(
    text: widget.m.dateOfBirth == null
        ? ''
        : DateFormat('dd / MM / yyyy').format(widget.m.dateOfBirth!),
  );
  late final _address = TextEditingController(text: widget.m.address ?? '');
  late EmergencyContact _ec = widget.m.emergencyContact;
  Map<String, String> _errors = {};
  bool _busy = false;

  @override
  void dispose() {
    for (final c in [_name, _email, _mobile, _dob, _address]) {
      c.dispose();
    }
    super.dispose();
  }

  void _clear(String key) {
    if (_errors.containsKey(key)) setState(() => _errors.remove(key));
  }

  Future<void> _save() async {
    final m = widget.m;
    final errors = <String, String>{
      'full_name': ?Validators.name(_name.text),
      'email': ?Validators.email(_email.text),
      if (_mobile.text.trim().isNotEmpty)
        'mobile': ?Validators.mobile(_mobile.text),
      if (_dob.text.trim().isNotEmpty)
        'date_of_birth': ?Validators.dateOfBirth(_dob.text),
    };
    setState(() => _errors = errors);
    if (errors.isNotEmpty) return;
    final dob = Validators.parseDate(_dob.text);
    final changes = <String, Object?>{
      if (_name.text.trim() != m.fullName) 'full_name': _name.text.trim(),
      if (_email.text.trim().toLowerCase() != m.email)
        'email': _email.text.trim().toLowerCase(),
      if (_mobile.text.trim() != (m.mobile ?? ''))
        'mobile': _mobile.text.trim(),
      if (dob != null && dob != m.dateOfBirth)
        'date_of_birth': DateFormat('yyyy-MM-dd').format(dob),
      if (_address.text.trim() != (m.address ?? ''))
        'address': _address.text.trim(),
      if (_ec != m.emergencyContact) 'emergency_contact': _ec.toJson(),
    };
    if (changes.isEmpty) {
      context.pop();
      return;
    }
    setState(() => _busy = true);
    try {
      await ref.read(memberRepositoryProvider).update(changes);
      if (!mounted) return;
      showToast(context, 'Details saved');
      goBack(context, Routes.profile);
    } on ApiException catch (e) {
      if (!mounted) return;
      final fe = e.fieldErrors;
      if (fe.isNotEmpty) {
        setState(() => _errors = fe);
      } else if (e.code == 'email_in_use') {
        setState(() => _errors = {'email': e.message});
      } else {
        showToast(context, e.message);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _editEmergency() async {
    final result = await showAppSheet<EmergencyContact>(
      context,
      child: _EmergencySheet(initial: _ec),
    );
    if (result != null) setState(() => _ec = result);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final ec = _ec;
    final ecErr =
        _errors['emergency_contact.phone'] ?? _errors['emergency_contact.name'];
    return FlowPage(
      content: [
        const ScreenHeader('Personal details', fallback: Routes.profile),
        if (widget.offline) ...[
          const SizedBox(height: 12),
          const OfflineBanner(),
        ],
        const SizedBox(height: 20),
        Row(
          children: [
            Container(
              width: 64,
              height: 64,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: t.tint, shape: BoxShape.circle),
              child: Text(
                widget.m.initials,
                style: AppText.cardTitle(t.tintInk, 22),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Profile photo', style: AppText.bodyStrong(t.ink)),
                  TextLink(
                    'Change photo',
                    size: 13,
                    onTap: () =>
                        showNotInPrototype(context, feature: 'Profile photos'),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        AutofillGroup(
          child: Column(
            children: [
              AppTextField(
                label: 'Full name',
                controller: _name,
                error: _errors['full_name'],
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.name],
                onChanged: (_) => _clear('full_name'),
              ),
              const SizedBox(height: 10),
              AppTextField(
                label: 'Email',
                controller: _email,
                error: _errors['email'],
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.email],
                onChanged: (_) => _clear('email'),
              ),
              const SizedBox(height: 10),
              AppTextField(
                label: 'Mobile',
                controller: _mobile,
                error: _errors['mobile'],
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.next,
                inputFormatters: [mobileFormatter()],
                autofillHints: const [AutofillHints.telephoneNumber],
                onChanged: (_) => _clear('mobile'),
              ),
              const SizedBox(height: 10),
              AppTextField(
                label: 'Date of birth',
                controller: _dob,
                hint: 'DD / MM / YYYY',
                error: _errors['date_of_birth'],
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                inputFormatters: [dateFormatter()],
                autofillHints: const [AutofillHints.birthday],
                onChanged: (_) => _clear('date_of_birth'),
              ),
              const SizedBox(height: 10),
              AppTextField(
                label: 'Address',
                controller: _address,
                error: _errors['address'],
                maxLines: 2,
                textCapitalization: TextCapitalization.words,
                autofillHints: const [AutofillHints.fullStreetAddress],
                onChanged: (_) => _clear('address'),
              ),
            ],
          ),
        ),
        const SectionLabel('In case of emergency', top: 18),
        AppCard(
          onTap: _editEmergency,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          semanticLabel: ec.name == null
              ? 'Add an emergency contact'
              : 'Emergency contact ${ec.name}, ${[?ec.relation, ?ec.phone].join(', ')}. Edit',
          child: Row(
            children: [
              IconTile(
                Icons.favorite_rounded,
                size: 38,
                background: t.badTint,
                color: t.bad,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ec.name ?? 'Add an emergency contact',
                      style: AppText.bodyStrong(t.ink),
                    ),
                    if (ec.name != null)
                      Text(
                        [?ec.relation, ?ec.phone].join(' · '),
                        style: AppText.caption(t.mute),
                      ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: t.mute),
            ],
          ),
        ),
        if (ecErr != null) ...[
          const SizedBox(height: 6),
          Text(ecErr, style: AppText.smallStrong(t.bad)),
        ],
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text(
            'Staff only see this if something happens to you in the gym.',
            style: AppText.caption(t.mute),
          ),
        ),
      ],
      bottom: [PrimaryButton('Save changes', loading: _busy, onPressed: _save)],
    );
  }
}

class _EmergencySheet extends StatefulWidget {
  const _EmergencySheet({required this.initial});
  final EmergencyContact initial;

  @override
  State<_EmergencySheet> createState() => _EmergencySheetState();
}

class _EmergencySheetState extends State<_EmergencySheet> {
  late final _name = TextEditingController(text: widget.initial.name ?? '');
  late final _relation = TextEditingController(
    text: widget.initial.relation ?? '',
  );
  late final _phone = TextEditingController(text: widget.initial.phone ?? '');
  Map<String, String> _errors = {};

  @override
  void dispose() {
    for (final c in [_name, _relation, _phone]) {
      c.dispose();
    }
    super.dispose();
  }

  void _done() {
    final errors = <String, String>{
      'name': ?Validators.name(_name.text),
      'phone': ?Validators.mobile(_phone.text),
    };
    setState(() => _errors = errors);
    if (errors.isNotEmpty) return;
    Navigator.of(context).pop(
      EmergencyContact(
        name: _name.text.trim(),
        relation: _relation.text.trim().isEmpty ? null : _relation.text.trim(),
        phone: _phone.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return BottomSheetScaffold(
      children: [
        Text('Emergency contact', style: AppText.title(t.ink)),
        const SizedBox(height: 14),
        AppTextField(
          label: 'Name',
          controller: _name,
          error: _errors['name'],
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: 10),
        AppTextField(
          label: 'Relationship',
          controller: _relation,
          hint: 'Partner, parent, friend',
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: 10),
        AppTextField(
          label: 'Mobile',
          controller: _phone,
          error: _errors['phone'],
          keyboardType: TextInputType.phone,
          inputFormatters: [mobileFormatter()],
          onSubmitted: (_) => _done(),
        ),
        const SizedBox(height: 16),
        PrimaryButton('Done', onPressed: _done),
      ],
    );
  }
}
