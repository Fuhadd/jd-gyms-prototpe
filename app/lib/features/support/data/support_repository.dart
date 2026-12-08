import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/cached_fetch.dart';
import '../../../core/api/cached_get.dart';
import '../../../core/providers.dart';
import '../../payments/data/payments_repository.dart';
import '../domain/support_models.dart';

/// Every help article. Search and category filtering happen on the phone, so Help works
/// offline once loaded.
final articlesProvider = FutureProvider.autoDispose<Loaded<List<Article>>>(
  (ref) => cachedGet(ref, '/help/articles', (j) => listOf(j, Article.fromJson)),
);

final conversationProvider = FutureProvider.autoDispose<Loaded<Conversation>>(
  (ref) => cachedGet(
    ref,
    '/support/conversation',
    (j) => Conversation.fromJson(j as Map<String, dynamic>),
  ),
);

/// Shown with feedback so the team knows which build it came from.
const appVersion = '2.0.0 (concept)';

class SupportRepository {
  SupportRepository(this._ref);
  final Ref _ref;

  Future<List<SupportMessage>> send(String text, {String? topic}) async {
    final j = await _ref
        .read(apiClientProvider)
        .post(
          '/support/messages',
          body: {'text': text.trim(), 'topic': ?topic},
        );
    final r = SendResult.fromJson(j as Map<String, dynamic>);
    // A refund from the scripted agent shows up in Payments.
    _ref.invalidate(paymentsProvider);
    return r.messages;
  }

  Future<Received> feedback({
    required int score,
    String? topic,
    required String text,
  }) async {
    final j = await _ref
        .read(apiClientProvider)
        .post(
          '/feedback',
          body: {
            'score': score,
            'topic': ?topic,
            'text': text.trim(),
            'app_version': appVersion,
          },
        );
    return Received.fromJson(j as Map<String, dynamic>);
  }

  Future<Received> messageGym(String gymId, String topic, String text) async {
    final j = await _ref
        .read(apiClientProvider)
        .post(
          '/gyms/$gymId/messages',
          body: {'topic': topic, 'text': text.trim()},
        );
    return Received.fromJson(j as Map<String, dynamic>);
  }

  Future<Received> reportFault(
    String gymId,
    String machine,
    String? text,
  ) async {
    final j = await _ref
        .read(apiClientProvider)
        .post(
          '/gyms/$gymId/fault-reports',
          body: {
            'machine': machine.trim(),
            if (text != null && text.trim().isNotEmpty) 'text': text.trim(),
          },
        );
    return Received.fromJson(j as Map<String, dynamic>);
  }
}

final supportRepositoryProvider = Provider<SupportRepository>(
  SupportRepository.new,
);
