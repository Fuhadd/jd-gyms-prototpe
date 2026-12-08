/// The app's single source of "now". Tests and goldens fix it with [setClock].
DateTime Function() _now = DateTime.now;

DateTime clockNow() => _now();

/// Fixes the time for tests; pass null to go back to the real clock.
void setClock(DateTime Function()? fn) => _now = fn ?? DateTime.now;
