"""Generate the app's freezed API models from docs/openapi.json.

Usage: python3 tool/gen_models.py, then `dart run build_runner build` in app/.
Hand-written models (Money, gyms, plans) are imported rather than generated.
"""

from __future__ import annotations

import json
import pathlib
import re
import subprocess

ROOT = pathlib.Path(__file__).resolve().parent.parent
SPEC = json.loads((ROOT / "docs" / "openapi.json").read_text())["components"]["schemas"]
LIB = ROOT / "app" / "lib"

# Schema name -> Dart class name, grouped by the feature file they live in.
FILES: dict[str, dict[str, str]] = {
    "features/classes/domain/class_models.dart": {
        "ClassSummary": "GymClass",
        "ClassList": "ClassList",
        "BookingOut": "Booking",
        "WaitlistOut": "WaitlistEntry",
        "BookingsResponse": "BookingsData",
        "CancelResponse": "CancelResult",
        "PendingRating": "PendingRating",
        "RatingOut": "RatingResult",
    },
    "features/profile/domain/member_models.dart": {
        "MemberProfile": "MemberProfile",
        "EmergencyContact": "EmergencyContact",
        "GymRef": "GymRef",
        "DeviceOut": "Device",
        "ExportResponse": "ExportData",
    },
    "features/progress/domain/progress_models.dart": {
        "ProgressSummary": "ProgressSummary",
        "MonthStats": "MonthStats",
        "VisitOut": "Visit",
    },
    "features/notifications/domain/notification_models.dart": {
        "NotificationsOut": "NotificationsData",
        "NotificationGroup": "NotificationGroup",
        "NotificationOut": "AppNotification",
        "NotificationPrefsOut": "NotificationPrefs",
    },
    "features/rewards/domain/rewards_models.dart": {
        "RewardsOut": "RewardsData",
        "Tier": "Tier",
        "LinkedAccount": "LinkedAccount",
        "EarnTask": "EarnTask",
        "CashTx": "CashTx",
        "LinkStatusOut": "LinkStatus",
        "OfferSummary": "OfferSummary",
        "OfferDetail": "OfferDetail",
        "ReferralsOut": "Referrals",
        "Friend": "Friend",
        "ShareOut": "ShareInfo",
    },
    "features/membership/domain/membership_models.dart": {
        "MembershipOut": "MembershipInfo",
        "PlanRef": "PlanRef",
        "FreezeOut": "FreezeInfo",
        "PendingPlan": "PendingPlan",
        "Cancellation": "Cancellation",
        "FailedPayment": "FailedPayment",
    },
    "features/payments/domain/payment_models.dart": {
        "PaymentsOut": "PaymentsData",
        "MethodOut": "PaymentMethodInfo",
        "PaymentRow": "PaymentRow",
        "RetryResponse": "RetryResult",
    },
    "features/pass/domain/pass_models.dart": {
        "PassOut": "PassData",
        "OfflineSpec": "OfflineSpec",
        "PinOut": "PinData",
    },
    "features/support/domain/support_models.dart": {
        "ConversationOut": "Conversation",
        "MessageOut": "SupportMessage",
        "SendResult": "SendResult",
        "Article": "Article",
        "Received": "Received",
        "PrivacyPrefsOut": "PrivacyPrefs",
    },
    "features/gyms/domain/alert_models.dart": {
        "QuietAlertOut": "QuietAlert",
    },
}
EXTERNAL = {"Money": ("Money", "core/domain/money.dart")}
WHERE = {schema: (cls, path) for path, m in FILES.items() for schema, cls in m.items()}
DART_KEYWORDS = {"class": "klass"}


def camel(s: str) -> str:
    head, *rest = s.split("_")
    return head + "".join(p[:1].upper() + p[1:] for p in rest)


def dart_type(name: str, v: dict, imports: set[str], here: str) -> tuple[str, bool]:
    """Returns (type, nullable)."""
    if "anyOf" in v:
        opts = [x for x in v["anyOf"] if x.get("type") != "null"]
        t, _ = dart_type(name, opts[0], imports, here)
        return t, True
    if "$ref" in v:
        ref = v["$ref"].split("/")[-1]
        if ref in EXTERNAL:
            cls, path = EXTERNAL[ref]
        else:
            cls, path = WHERE[ref]
        if path != here:
            imports.add(path)
        return cls, False
    t = v.get("type")
    if t == "array":
        inner, _ = dart_type(name, v["items"], imports, here)
        return f"List<{inner}>", False
    if t == "string":
        if v.get("format") in ("date", "date-time") or name.endswith("_at"):
            return "DateTime", False
        return "String", False
    if t == "integer":
        return "int", False
    if t == "number":
        return "double", False
    if t == "boolean":
        return "bool", False
    return "Map<String, dynamic>", False


def relative(from_path: str, to_path: str) -> str:
    a = pathlib.PurePosixPath(from_path).parent
    b = pathlib.PurePosixPath(to_path)
    up = len(a.parts)
    return "../" * up + str(b)


def gen_file(path: str, classes: dict[str, str]) -> str:
    imports: set[str] = set()
    bodies = []
    for schema, cls in classes.items():
        s = SPEC[schema]
        req = set(s.get("required", []))
        fields = []
        for name, v in s.get("properties", {}).items():
            t, nullable = dart_type(name, v, imports, path)
            dname = DART_KEYWORDS.get(name, camel(name))
            key = f"@JsonKey(name: '{name}') " if dname != camel(name) else ""
            if name in req and not nullable:
                fields.append(f"    {key}required {t} {dname},")
            elif name in req or nullable:
                fields.append(f"    {key}{t}? {dname},")
            elif t.startswith("List<"):
                fields.append(f"    {key}@Default(<{t[5:-1]}>[]) {t} {dname},")
            elif t == "bool":
                fields.append(f"    {key}@Default(false) bool {dname},")
            else:
                fields.append(f"    {key}{t}? {dname},")
        doc = s.get("description") or f"`{schema}` from the API."
        doc = " ".join(doc.split())
        bodies.append(
            f"/// {doc}\n@freezed\nabstract class {cls} with _${cls} {{\n"
            f"  const factory {cls}({{\n" + "\n".join(fields) + f"\n  }}) = _{cls};\n\n"
            f"  factory {cls}.fromJson(Map<String, dynamic> json) =>\n"
            f"      _${cls}FromJson(json);\n}}\n"
        )
    stem = pathlib.PurePosixPath(path).stem
    imp = "".join(f"import '{relative(path, p)}';\n" for p in sorted(imports))
    return (
        "// Generated from docs/openapi.json by tool/gen_models.py. Do not edit by hand.\n"
        "import 'package:freezed_annotation/freezed_annotation.dart';\n\n"
        + (imp + "\n" if imp else "")
        + f"part '{stem}.freezed.dart';\npart '{stem}.g.dart';\n\n"
        + "\n".join(bodies)
    )


def main() -> None:
    for path, classes in FILES.items():
        out = LIB / path
        out.parent.mkdir(parents=True, exist_ok=True)
        out.write_text(gen_file(path, classes))
    subprocess.run(["dart", "format", str(LIB / "features")], check=False, capture_output=True)
    print(f"Wrote {len(FILES)} model files.")


if __name__ == "__main__":
    main()
