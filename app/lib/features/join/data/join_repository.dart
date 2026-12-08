import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/api/api_client.dart';
import '../../../core/device/device_info.dart';
import '../../../core/providers.dart';
import '../../gyms/domain/gym_models.dart';
import '../domain/join_models.dart';

/// Card details for a simulated payment. Only sent to the prototype API.
class CardInput {
  const CardInput({
    required this.number,
    required this.expMonth,
    required this.expYear,
    required this.cvc,
  });
  final String number;
  final int expMonth;
  final int expYear;
  final String cvc;
}

class JoinRepository {
  JoinRepository(this._api);
  final ApiClient _api;

  Future<List<GymSummary>> gyms({String? query}) async {
    final j = await _api.get(
      '/gyms',
      query: {if (query != null && query.trim().isNotEmpty) 'q': query.trim()},
    );
    return [
      for (final g in j as List) GymSummary.fromJson(g as Map<String, dynamic>),
    ];
  }

  Future<List<Plan>> plans(String gymId) async {
    final j = await _api.get('/plans', query: {'gym_id': gymId});
    return [
      for (final p in j as List) Plan.fromJson(p as Map<String, dynamic>),
    ];
  }

  /// Creates the member. Returns the token response and the receipt.
  Future<(Map<String, dynamic>, JoinResult)> join(
    JoinDraft d,
    PayMethod method, {
    CardInput? card,
  }) async {
    final j =
        await _api.post(
              '/members',
              body: {
                'gym_id': d.gymId,
                'plan_id': d.plan!.id,
                'full_name': d.fullName,
                'email': d.email,
                'mobile': d.mobile,
                'date_of_birth': DateFormat(
                  'yyyy-MM-dd',
                ).format(d.dateOfBirth!),
                'marketing_opt_in': d.marketingOptIn,
                'payment': {
                  'method': method.wire,
                  if (card != null) ...{
                    'card_number': card.number,
                    'exp_month': card.expMonth,
                    'exp_year': card.expYear,
                    'cvc': card.cvc,
                  },
                },
                'device': deviceInfo(),
              },
            )
            as Map<String, dynamic>;
    return (j['tokens'] as Map<String, dynamic>, JoinResult.fromJson(j));
  }

  Future<void> setup({
    required bool faceId,
    required bool notifications,
    required bool classReminders,
    required bool quietAlerts,
    required bool offers,
    required bool wallet,
  }) => _api.post(
    '/members/me/setup',
    body: {
      'face_id': faceId,
      'notifications_enabled': notifications,
      'notifications': {
        'class_reminders': classReminders,
        'quiet_alerts': quietAlerts,
        'offers': offers,
      },
      'wallet': wallet,
    },
  );
}

final joinRepositoryProvider = Provider<JoinRepository>(
  (ref) => JoinRepository(ref.watch(apiClientProvider)),
);

class JoinDraftNotifier extends Notifier<JoinDraft> {
  @override
  JoinDraft build() => const JoinDraft();

  void update(JoinDraft Function(JoinDraft d) f) => state = f(state);
  void reset() => state = const JoinDraft();
}

final joinDraftProvider = NotifierProvider<JoinDraftNotifier, JoinDraft>(
  JoinDraftNotifier.new,
);

/// The receipt from joining, for JoinDone.
final joinResultProvider = StateProvider<JoinResult?>((ref) => null);

final joinGymsProvider = FutureProvider.autoDispose
    .family<List<GymSummary>, String>(
      (ref, q) => ref.watch(joinRepositoryProvider).gyms(query: q),
    );

final joinPlansProvider = FutureProvider.autoDispose.family<List<Plan>, String>(
  (ref, gymId) => ref.watch(joinRepositoryProvider).plans(gymId),
);

/// The name entered at join, kept for the welcome card.
final joinedNameProvider = StateProvider<String?>((ref) => null);
