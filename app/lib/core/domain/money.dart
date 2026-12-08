import 'package:freezed_annotation/freezed_annotation.dart';

part 'money.freezed.dart';
part 'money.g.dart';

/// An amount from the API: pence for maths, display for showing. A null [pence] means
/// the price is not known (shown as "Price set by your gym").
@freezed
abstract class Money with _$Money {
  const factory Money({int? pence, required String display}) = _Money;

  factory Money.fromJson(Map<String, dynamic> json) => _$MoneyFromJson(json);
}
