import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

import '../../../core/api/cached_fetch.dart';
import '../../../core/api/cached_get.dart';
import '../../../core/providers.dart';
import '../../membership/data/membership_repository.dart';
import '../domain/payment_models.dart';

final paymentsProvider = FutureProvider.autoDispose<Loaded<PaymentsData>>(
  (ref) => cachedGet(
    ref,
    '/payments',
    (j) => PaymentsData.fromJson(j as Map<String, dynamic>),
  ),
);

final paymentMethodProvider =
    FutureProvider.autoDispose<Loaded<PaymentMethodInfo>>(
      (ref) => cachedGet(
        ref,
        '/payment-method',
        (j) => PaymentMethodInfo.fromJson(j as Map<String, dynamic>),
      ),
    );

/// Where receipts are saved before sharing. Overridden in tests.
final receiptDirProvider = Provider<Future<Directory> Function()>(
  (ref) => getTemporaryDirectory,
);

class NewCard {
  const NewCard({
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

class PaymentsRepository {
  PaymentsRepository(this._ref);
  final Ref _ref;

  Future<PaymentMethodInfo> setMethod(String kind, {NewCard? card}) async {
    final j = await _ref
        .read(apiClientProvider)
        .put(
          '/payment-method',
          body: {
            'kind': kind,
            if (card != null) ...{
              'card_number': card.number,
              'exp_month': card.expMonth,
              'exp_year': card.expYear,
              'cvc': card.cvc,
            },
          },
        );
    _ref
      ..invalidate(paymentMethodProvider)
      ..invalidate(paymentsProvider)
      ..invalidate(membershipProvider);
    return PaymentMethodInfo.fromJson(j as Map<String, dynamic>);
  }

  Future<RetryResult> retry() async {
    final j = await _ref.read(apiClientProvider).post('/payments/retry');
    _ref
      ..invalidate(paymentsProvider)
      ..invalidate(membershipProvider);
    return RetryResult.fromJson(j as Map<String, dynamic>);
  }

  /// Downloads a receipt PDF and returns where it was saved.
  Future<String> receipt(PaymentRow p) async {
    final bytes = await _ref
        .read(apiClientProvider)
        .getBytes('/payments/${p.id}/receipt');
    final dir = await _ref.read(receiptDirProvider)();
    final file = File('${dir.path}/jd-gyms-receipt-${p.id}.pdf');
    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  }
}

final paymentsRepositoryProvider = Provider<PaymentsRepository>(
  PaymentsRepository.new,
);
