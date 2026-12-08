import 'package:freezed_annotation/freezed_annotation.dart';

part 'class_query.freezed.dart';

const classTypes = ['Strength', 'Cardio', 'Cycle', 'Mind & body', 'HIIT'];
const classIntensities = ['Easy', 'Medium', 'Hard'];
const timesOfDay = {
  'morning': 'Morning',
  'daytime': 'Daytime',
  'evening': 'Evening',
};

/// Which classes to list: a day plus the filters.
@freezed
abstract class ClassQuery with _$ClassQuery {
  const ClassQuery._();
  const factory ClassQuery({
    required DateTime day,
    @Default(<String>{}) Set<String> types,
    String? timeOfDay,
    @Default(<String>{}) Set<String> intensities,
    @Default(false) bool hasSpace,
  }) = _ClassQuery;

  bool get filtered =>
      types.isNotEmpty ||
      timeOfDay != null ||
      intensities.isNotEmpty ||
      hasSpace;

  int get filterCount =>
      types.length +
      (timeOfDay == null ? 0 : 1) +
      intensities.length +
      (hasSpace ? 1 : 0);

  Map<String, dynamic> toQuery() => {
    'date':
        '${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')}',
    if (types.isNotEmpty) 'type': types.join(','),
    'time_of_day': ?timeOfDay,
    if (intensities.isNotEmpty) 'intensity': intensities.join(','),
    if (hasSpace) 'has_space': 'true',
  };

  ClassQuery cleared() => ClassQuery(day: day);
}
