import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/api/cached_fetch.dart';
import '../../../core/device/screen_light.dart';
import '../../../core/router/routes.dart';
import '../../../core/session/session.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/pass_repository.dart';
import '../domain/pass_codes.dart';
import '../domain/pass_models.dart';
import 'pass_blocked.dart';
import '../../../core/util/clock.dart';

/// Keeps the screen at full brightness while mounted.
mixin BrightScreen<T extends ConsumerStatefulWidget> on ConsumerState<T> {
  late final ScreenLight _light = ref.read(screenLightProvider);

  @override
  void initState() {
    super.initState();
    _light.max();
  }

  @override
  void dispose() {
    _light.reset();
    super.dispose();
  }
}

class PassScreen extends ConsumerStatefulWidget {
  const PassScreen({super.key});

  @override
  ConsumerState<PassScreen> createState() => _PassScreenState();
}

class _PassScreenState extends ConsumerState<PassScreen> with BrightScreen {
  String? _refetchedFor;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final pass = ref.watch(passProvider);
    final creds = ref.watch(sessionProvider).credentials;
    final err = pass.error;
    final blocked = err is ApiException && err.status == 403 ? err : null;

    return Scaffold(
      backgroundColor: t.bg,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, c) => SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: c.maxHeight - 32),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Semantics(
                            header: true,
                            child: Text(
                              'Entry pass',
                              style: AppText.display(26, t.ink),
                            ),
                          ),
                        ),
                        const BackCircleButton(icon: Icons.close_rounded),
                      ],
                    ),
                    const SizedBox(height: 26),
                    if (blocked != null)
                      PassBlocked(error: blocked)
                    else if (pass.isLoading && !pass.hasValue)
                      const Skeleton(height: 420, radius: 30)
                    else
                      EverySecond(
                        builder: (context) => _card(
                          context,
                          pass.valueOrNull,
                          creds?.passSecret,
                          creds?.deviceId,
                        ),
                      ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: SecondaryButton(
                            'Add to Wallet',
                            height: 54,
                            fontSize: 14,
                            icon: Icons.account_balance_wallet_outlined,
                            onPressed: () => _wallet(context),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: SecondaryButton(
                            'Show PIN instead',
                            height: 54,
                            fontSize: 14,
                            onPressed: () =>
                                context.pushReplacement(Routes.passPin),
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    const SizedBox(height: 20),
                    _HelpLine(onHelp: () => context.push(Routes.support)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _card(
    BuildContext context,
    Loaded<PassData>? loaded,
    String? secret,
    int? deviceId,
  ) {
    final now = clockNow();
    final p = loaded?.value;
    final fromCache = loaded?.fromCache ?? true;
    final online = p != null && !fromCache && p.expiresAt.isAfter(now);
    if (p != null && !fromCache && !online && _refetchedFor != p.token) {
      // The online code ran out: get a fresh one, using the offline code meanwhile.
      _refetchedFor = p.token;
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => ref.invalidate(passProvider),
      );
    }
    final String code;
    final int left;
    if (online) {
      code = p.token;
      left = p.expiresAt.difference(now).inSeconds.clamp(0, 999) + 1;
    } else if (secret != null && deviceId != null) {
      code = PassCodes.offlineCode(secret, deviceId, PassCodes.step(now));
      left = PassCodes.secondsLeft(now);
    } else {
      code = '';
      left = 0;
    }
    final name =
        p?.memberName ?? ref.read(sessionProvider).credentials?.firstName ?? '';
    return PassCard(
      code: code,
      secondsLeft: left,
      name: name,
      accessLine: p?.accessLine ?? 'Your entry pass',
      offline: !online,
    );
  }

  Future<void> _wallet(BuildContext context) {
    final t = context.tok;
    return showAppSheet<void>(
      context,
      child: Builder(
        builder: (context) => BottomSheetScaffold(
          children: [
            const SizedBox(height: 20),
            SheetIcon(
              Icons.account_balance_wallet_outlined,
              background: t.tint,
              color: t.tintInk,
            ),
            const SizedBox(height: 16),
            Text('Wallet pass, simulated', style: AppText.display(26, t.ink)),
            const SizedBox(height: 6),
            Text(
              'In the real app this adds your pass to Apple Wallet or Google Wallet, and '
              'to your watch. In this concept nothing is added to your phone.',
              style: AppText.lead(t.mute),
            ),
            const SizedBox(height: 20),
            PrimaryButton('OK', onPressed: () => Navigator.of(context).pop()),
          ],
        ),
      ),
    );
  }
}

/// The big green pass with a white QR panel.
class PassCard extends StatelessWidget {
  const PassCard({
    super.key,
    required this.code,
    required this.secondsLeft,
    required this.name,
    required this.accessLine,
    required this.offline,
  });
  final String code;
  final int secondsLeft;
  final String name;
  final String accessLine;
  final bool offline;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: t.g,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
            decoration: BoxDecoration(
              color: t.qr,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              children: [
                Semantics(
                  label:
                      'Entry QR code for $name. Hold it to the gate scanner.',
                  image: true,
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: code.isEmpty
                        ? const SizedBox()
                        : QrImageView(
                            data: code,
                            padding: EdgeInsets.zero,
                            eyeStyle: QrEyeStyle(
                              eyeShape: QrEyeShape.square,
                              color: t.onG,
                            ),
                            dataModuleStyle: QrDataModuleStyle(
                              dataModuleShape: QrDataModuleShape.square,
                              color: t.onG,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 16),
                Semantics(
                  liveRegion: false,
                  label: 'New code in $secondsLeft seconds. Screen brightened.',
                  excludeSemantics: true,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: t.g,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          'New code in ${secondsLeft}s · screen brightened',
                          style: AppText.body(t.onG.withValues(alpha: .72), 14),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 14, 10, 4),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, style: AppText.cardTitle(t.onG, 18)),
                      Text(accessLine, style: AppText.small(t.onG)),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: t.qr.withValues(alpha: .55),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    offline ? 'Offline code' : 'Offline ready',
                    style: AppText.smallStrong(t.onG, 12),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HelpLine extends StatelessWidget {
  const _HelpLine({required this.onHelp});
  final VoidCallback onHelp;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Column(
      children: [
        Text(
          'Gate not reading it? Hold the phone 10 cm away, or',
          textAlign: TextAlign.center,
          style: AppText.lead(t.mute, 13),
        ),
        TextLink('get help from staff', size: 13, onTap: onHelp),
      ],
    );
  }
}
