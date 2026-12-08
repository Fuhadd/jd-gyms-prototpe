import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/util/formatters.dart';
import '../../../core/util/validators.dart';
import '../../../core/widgets/widgets.dart';
import '../data/join_repository.dart';
import '../domain/join_models.dart';

/// Join step 3: about you.
class JoinDetailsScreen extends ConsumerStatefulWidget {
  const JoinDetailsScreen({super.key});

  @override
  ConsumerState<JoinDetailsScreen> createState() => _JoinDetailsScreenState();
}

class _JoinDetailsScreenState extends ConsumerState<JoinDetailsScreen> {
  late final JoinDraftSnapshot _start = JoinDraftSnapshot(
    ref.read(joinDraftProvider),
  );
  late final _name = TextEditingController(text: _start.name);
  late final _email = TextEditingController(text: _start.email);
  late final _mobile = TextEditingController(text: _start.mobile);
  late final _dob = TextEditingController(text: _start.dob);
  late bool _marketing = _start.marketing;
  Map<String, String> _errors = {};

  @override
  void initState() {
    super.initState();
    _errors = Map.of(ref.read(joinDraftProvider).fieldErrors);
  }

  @override
  void dispose() {
    for (final c in [_name, _email, _mobile, _dob]) {
      c.dispose();
    }
    super.dispose();
  }

  void _continue() {
    final errors = <String, String>{
      'full_name': ?Validators.name(_name.text),
      'email': ?Validators.email(_email.text),
      'mobile': ?Validators.mobile(_mobile.text),
      'date_of_birth': ?Validators.dateOfBirth(_dob.text),
    };
    setState(() => _errors = errors);
    if (errors.isNotEmpty) return;
    ref
        .read(joinDraftProvider.notifier)
        .update(
          (d) => d.copyWith(
            fullName: _name.text.trim(),
            email: _email.text.trim().toLowerCase(),
            mobile: _mobile.text.trim(),
            dateOfBirth: Validators.parseDate(_dob.text),
            marketingOptIn: _marketing,
            fieldErrors: const {},
          ),
        );
    context.push(Routes.joinPay);
  }

  void _clear(String key) {
    if (_errors.containsKey(key)) setState(() => _errors.remove(key));
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return FlowPage(
      content: [
        const Row(
          children: [
            BackCircleButton(fallback: Routes.joinPlan),
            SizedBox(width: 12),
            Expanded(child: StepProgress(step: 3, total: 4)),
          ],
        ),
        const SizedBox(height: 22),
        Semantics(
          header: true,
          child: Text('About you', style: AppText.h1(t.ink)),
        ),
        const SizedBox(height: 6),
        Text(
          "So staff can help you, and your pass knows it's you.",
          style: AppText.lead(t.mute),
        ),
        const SizedBox(height: 18),
        AutofillGroup(
          child: Column(
            children: [
              AppTextField(
                label: 'Full name',
                controller: _name,
                hint: 'Alex Morgan',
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
                hint: 'name@example.com',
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
                hint: '07700 900000',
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
                textInputAction: TextInputAction.done,
                inputFormatters: [dateFormatter()],
                autofillHints: const [AutofillHints.birthday],
                onChanged: (_) => _clear('date_of_birth'),
                onSubmitted: (_) => _continue(),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        CheckRow(
          value: _marketing,
          onChanged: (v) => setState(() => _marketing = v),
          label:
              'Tell me about quiet times and offers. You can change this in Settings.',
        ),
      ],
      bottom: [PrimaryButton('Continue', onPressed: _continue)],
    );
  }
}

/// Text versions of the draft, to fill the fields when coming back to this step.
class JoinDraftSnapshot {
  JoinDraftSnapshot(JoinDraft d)
    : name = d.fullName,
      email = d.email,
      mobile = d.mobile,
      dob = d.dateOfBirth == null
          ? ''
          : DateFormat('dd / MM / yyyy').format(d.dateOfBirth!),
      marketing = d.marketingOptIn;
  final String name;
  final String email;
  final String mobile;
  final String dob;
  final bool marketing;
}
